from config import MEMORY_SIZE, WORD_SIZE
from hardware.cu import ControlUnit
from hardware.memory import DataMemory, InstructionMemory
from hardware.pipeline import Pipeline


class CPU:
    def __init__(
        self,
        instruction_memory: InstructionMemory,
        data_memory: DataMemory,
        pipeline: Pipeline,
        pipeline_enabled=False,
    ):
        self.acc = 0
        self.dr = 0
        self.sp = MEMORY_SIZE
        self.pc = 0
        self.flags = [0, 0, 0, 0]  # NZVC
        self.ar = 0
        self.halted = False

        self.interrupts_enable = True
        self.in_interrupts = False
        self.pending_interrupts = False
        self.interrupt_return_pc = None

        self.interrupt_saved_acc = None
        self.interrupt_saved_flags = None

        self.instruction_memory = instruction_memory
        self.data_memory = data_memory

        self.pipeline = pipeline
        self.pipeline_enabled = pipeline_enabled

        self.control_unit = ControlUnit()
        self.execute_step = 0

        self.stage = "IF"

    def branch(self, address):
        self.pc = address

        self.pipeline.if_id_instruction = None
        self.pipeline.if_id_pc = None

    def _sign_extend(self, operand):
        if operand & 0x800000:
            return -((operand ^ 0xFFFFFF) + 1)

        return operand

    def _get_value(self, source, operand, instruction_pc, alu_result):
        if source == "operand":
            return operand

        if source == "immediate":
            return self._sign_extend(operand)

        if source == "acc":
            return self.acc

        if source == "dr":
            return self.dr

        if source == "sp":
            return self.sp

        if source == "alu":
            return alu_result

        if source == "word_size":
            return WORD_SIZE

        if source == "instruction_next":
            return instruction_pc + WORD_SIZE

        if source == "pc_next":
            return self.pc + WORD_SIZE

        raise ValueError(f"Неизвестный вход из datapath: {source}")

    def apply_control_signals(
        self,
        signals,
        operand=None,
        instruction_pc=None,
    ):
        alu_result = None

        # alu signals
        if signals.alu_op is not None:
            left = self._get_value(
                signals.alu_src_a,
                operand,
                instruction_pc,
                alu_result,
            )

            right = self._get_value(
                signals.alu_src_b,
                operand,
                instruction_pc,
                alu_result,
            )

            alu_result = self.alu(
                left,
                right,
                signals.alu_op,
                update_flags=signals.flags_wr,
            )

        # ar signals
        if signals.ar_wr:
            self.ar = self._get_value(
                signals.ar_src,
                operand,
                instruction_pc,
                alu_result,
            )

        # mem read signals
        memory_value = None

        if signals.mem_read:
            memory_value = self.data_memory.load(self.ar)

        # dr signals
        if signals.dr_wr:
            if signals.dr_src == "memory":
                self.dr = memory_value
            else:
                self.dr = self._get_value(
                    signals.dr_src,
                    operand,
                    instruction_pc,
                    alu_result,
                )

        # sp signals
        if signals.sp_wr:
            self.sp = self._get_value(
                signals.sp_src,
                operand,
                instruction_pc,
                alu_result,
            )

        # acc signals
        if signals.acc_wr:
            self.acc = self._get_value(
                signals.acc_src,
                operand,
                instruction_pc,
                alu_result,
            )

        # mem write signals
        if signals.mem_write:
            value = self._get_value(
                signals.mem_write_src,
                operand,
                instruction_pc,
                alu_result,
            )

            self.data_memory.store(self.ar, value)

        # pc signals
        if signals.pc_wr:
            self.pc = self._get_value(
                signals.pc_src,
                operand,
                instruction_pc,
                alu_result,
            )

        # pipeline flush signals
        if signals.flush:
            self.pipeline.if_id_instruction = None
            self.pipeline.if_id_pc = None

    def instruction_fetch(self):
        signals = self.control_unit.fetch_signals()

        if signals.if_id_pc_wr:
            self.pipeline.if_id_pc = self.pc

        if signals.if_id_instr_wr:
            self.pipeline.if_id_instruction = self.instruction_memory.load(
                self.pc
            )

        self.apply_control_signals(signals)

    def decode_fetch(self):
        signals = self.control_unit.decode_stage_signals()

        instruction = self.pipeline.if_id_instruction

        opcode, operand = self.control_unit.decode_instruction(
            instruction
        )

        if signals.id_ex_pc_wr:
            if instruction is not None:
                self.pipeline.id_ex_pc = self.pipeline.if_id_pc
            else:
                self.pipeline.id_ex_pc = None

        if signals.id_ex_opcode_wr:
            self.pipeline.id_ex_opcode = opcode

        if signals.id_ex_operand_wr:
            self.pipeline.id_ex_operand = operand

    def execute_fetch(self):
        signals = self.control_unit.decode(
            self.pipeline.id_ex_opcode,
            self.pipeline.id_ex_operand,
            self.flags,
            self.execute_step,
        )

        self.apply_control_signals(
            signals,
            self.pipeline.id_ex_operand,
            self.pipeline.id_ex_pc,
        )

        if signals.step_wr:
            self.execute_step = signals.step_value

        if signals.ie_wr:
            self.interrupts_enable = signals.ie_value

        if signals.halt:
            self.halted = True

        if signals.iret:
            self.acc = self.interrupt_saved_acc
            self.flags = self.interrupt_saved_flags.copy()

            self.branch(self.interrupt_return_pc)

            self.interrupt_return_pc = None
            self.in_interrupts = False
            self.interrupts_enable = True

        if signals.wait:
            return False

        return signals.ex_done

    def alu(self, left, right, operation, update_flags=True):
        a = left & 0xFFFFFFFF
        b = right & 0xFFFFFFFF

        sign_a = -((a ^ 0xFFFFFFFF) + 1) if a & 0x80000000 else a
        sign_b = -((b ^ 0xFFFFFFFF) + 1) if b & 0x80000000 else b

        carry = 0
        total = 0

        if operation == "add":
            total = sign_a + sign_b
            carry = int(a + b > 0xFFFFFFFF)
        if operation == "sub":
            total = sign_a - sign_b
            carry = int(a < b)
        if operation == "mul":
            total = sign_a * sign_b
            carry = int(a * b > 0xFFFFFFFF)
        if operation == "div":
            total = abs(sign_a) // abs(sign_b)
            if (sign_a < 0) != (sign_b < 0):
                total = -total
        if operation == "mod":
            quotient = abs(sign_a) // abs(sign_b)
            if (sign_a < 0) != (sign_b < 0):
                quotient = -quotient

            total = sign_a - quotient * sign_b

        result = total & 0xFFFFFFFF

        if update_flags:
            self.flags[0] = int(bool(result & 0x80000000))
            self.flags[1] = int(result == 0)
            self.flags[2] = int(
                not -0x80000000 <= total <= 0x7FFFFFFF
            )
            self.flags[3] = carry

        if result & 0x80000000:
            return -((result ^ 0xFFFFFFFF) + 1)
        return result

    def tick(self):
        if not self.pipeline_enabled:
            self.tick_without_pipeline()
            return

        # получения прерываний до исполнения
        irq_signals = self.control_unit.interrupt_signals(
            self.pending_interrupts,
            self.interrupts_enable,
            self.in_interrupts,
            self.execute_step,
        )

        if irq_signals.irq_accept:
            return_pc = self.pipeline.id_ex_pc

            if self.accept_interrupt():
                if return_pc is not None:
                    self.interrupt_return_pc = return_pc

                return

        # EX
        if not self.execute_fetch():
            return

        if self.halted:
            return

        # прерывания после execute
        irq_signals = self.control_unit.interrupt_signals(
            self.pending_interrupts,
            self.interrupts_enable,
            self.in_interrupts,
            self.execute_step,
        )

        if irq_signals.irq_accept:
            if self.accept_interrupt():
                return

        # ID
        self.decode_fetch()

        # IF
        self.instruction_fetch()

    def tick_without_pipeline(self):
        if self.stage == "IF":
            irq_signals = self.control_unit.interrupt_signals(
                self.pending_interrupts,
                self.interrupts_enable,
                self.in_interrupts,
                self.execute_step,
            )

            if irq_signals.irq_accept:
                self.accept_interrupt()
                return

            self.instruction_fetch()
            self.stage = "ID"

        elif self.stage == "ID":
            self.decode_fetch()

            self.pipeline.if_id_instruction = None
            self.pipeline.if_id_pc = None

            self.stage = "EX"

        elif self.execute_fetch():
            self.pipeline.id_ex_pc = None
            self.pipeline.id_ex_opcode = None
            self.pipeline.id_ex_operand = None

            self.stage = "IF"

    def request_interrupt(self):
        if not self.interrupts_enable or self.in_interrupts:
            return

        if self.pending_interrupts:
            return

        self.pending_interrupts = True

    def accept_interrupt(self):
        self.interrupt_saved_acc = self.acc
        self.interrupt_saved_flags = self.flags.copy()

        if self.pipeline.if_id_instruction is not None:
            self.interrupt_return_pc = self.pipeline.if_id_pc
        else:
            self.interrupt_return_pc = self.pc

        handler_address = self.data_memory.load(2 * WORD_SIZE)

        self.pending_interrupts = False
        self.interrupts_enable = False
        self.in_interrupts = True

        self.pipeline.if_id_instruction = None
        self.pipeline.if_id_pc = None

        self.pipeline.id_ex_pc = None
        self.pipeline.id_ex_opcode = None
        self.pipeline.id_ex_operand = None

        self.execute_step = 0

        self.pc = handler_address

        return True