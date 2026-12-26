from config import OPCODE_TABLE, IMM_BINARY_OPS, MEM_BINARY_OPS


class ControlSignals:
    def __init__(self):
        self.acc_wr = False
        self.dr_wr = False
        self.ar_wr = False
        self.pc_wr = False
        self.sp_wr = False
        self.flags_wr = False

        self.acc_src = None
        self.dr_src = None
        self.ar_src = None
        self.pc_src = None
        self.sp_src = None

        self.alu_op = None
        self.alu_src_a = None
        self.alu_src_b = None

        self.mem_read = False
        self.mem_write = False
        self.mem_write_src = "dr"

        self.if_id_instr_wr = False
        self.if_id_pc_wr = False
        self.id_ex_opcode_wr = False
        self.id_ex_operand_wr = False
        self.id_ex_pc_wr = False

        self.wait = False
        self.flush = False
        self.continue_pipeline = not (self.wait | self.flush)

        self.wait = False
        self.flush = False
        self.ex_done = False

        self.step_wr = False
        self.step_value = None

        self.irq_accept = False
        self.ie_wr = False
        self.ie_value = False

        self.halt = False
        self.iret = False


class ControlUnit:
    def _wait(self, signals, next_step):
        signals.wait = True
        signals.step_wr = True
        signals.step_value = next_step
        return signals

    def _done(self, signals):
        signals.ex_done = True
        signals.step_wr = True
        signals.step_value = 0

        return signals

    def fetch_signals(self):
        signals = ControlSignals()
        signals.if_id_instr_wr = True
        signals.if_id_pc_wr = True

        signals.pc_wr = True
        signals.pc_src = "pc_next"

        return signals

    def decode_stage_signals(self):
        signals = ControlSignals()
        signals.id_ex_operand_wr = True
        signals.id_ex_opcode_wr = True
        signals.id_ex_pc_wr = True

        return signals

    def decode_instruction(self, instruction):
        if instruction is None:
            return None, None

        opcode = instruction >> 24
        operand = instruction & 0xFFFFFF

        return opcode, operand

    def interrupt_signals(
        self, pending_interrupts, interrupts_enable, in_interrupts, execute_step
    ):
        signals = ControlSignals()
        signals.irq_accept = (
            pending_interrupts
            and interrupts_enable
            and not in_interrupts
            and execute_step == 0
        )
        return signals

    def decode(self, opcode, operand, flags, execute_step):
        signals = ControlSignals()

        if opcode is None:
            return self._done(signals)

        if opcode == OPCODE_TABLE["loadi"][0]:
            signals.acc_wr = True
            signals.acc_src = "immediate"

            return self._done(signals)

        if opcode == OPCODE_TABLE["load_addr"][0]:
            signals.acc_wr = True
            signals.acc_src = "operand"

            return self._done(signals)

        if opcode == OPCODE_TABLE["load"][0]:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "operand"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.acc_wr = True
                signals.acc_src = "dr"

                return self._done(signals)

        if opcode == OPCODE_TABLE["load_sp"][0]:
            if execute_step == 0:
                signals.alu_op = "add"
                signals.alu_src_a = "sp"
                signals.alu_src_b = "immediate"

                signals.ar_wr = True
                signals.ar_src = "alu"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.acc_wr = True
                signals.acc_src = "dr"

                return self._done(signals)

        if opcode == OPCODE_TABLE["load_ind"][0]:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "operand"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.ar_wr = True
                signals.ar_src = "dr"

                return self._wait(signals, 3)

            if execute_step == 3:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 4)

            if execute_step == 4:
                signals.acc_wr = True
                signals.acc_src = "dr"

                return self._done(signals)

        if opcode in IMM_BINARY_OPS:
            signals.alu_op = IMM_BINARY_OPS[opcode]
            signals.alu_src_a = "acc"
            signals.alu_src_b = "immediate"

            signals.acc_wr = True
            signals.acc_src = "alu"
            signals.flags_wr = True

            return self._done(signals)

        if opcode in MEM_BINARY_OPS:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "operand"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.alu_op = MEM_BINARY_OPS[opcode]
                signals.alu_src_a = "acc"
                signals.alu_src_b = "dr"

                signals.acc_wr = True
                signals.acc_src = "alu"
                signals.flags_wr = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["cmpi"][0]:
            signals.alu_op = "sub"
            signals.alu_src_a = "acc"
            signals.alu_src_b = "immediate"
            signals.flags_wr = True

            return self._done(signals)

        if opcode == OPCODE_TABLE["cmp"][0]:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "operand"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.alu_op = "sub"
                signals.alu_src_a = "acc"
                signals.alu_src_b = "dr"
                signals.flags_wr = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["store"][0]:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "operand"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.dr_wr = True
                signals.dr_src = "acc"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.mem_write = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["store_ind"][0]:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "operand"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.ar_wr = True
                signals.ar_src = "dr"

                return self._wait(signals, 3)

            if execute_step == 3:
                signals.dr_wr = True
                signals.dr_src = "acc"

                return self._wait(signals, 4)

            if execute_step == 4:
                signals.mem_write = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["store_sp"][0]:
            if execute_step == 0:
                signals.alu_op = "add"
                signals.alu_src_a = "sp"
                signals.alu_src_b = "immediate"

                signals.ar_wr = True
                signals.ar_src = "alu"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.dr_wr = True
                signals.dr_src = "acc"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.mem_write = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["beq"][0]:
            if flags[1]:
                signals.pc_wr = True
                signals.pc_src = "operand"
                signals.flush = True

            return self._done(signals)

        if opcode == OPCODE_TABLE["bge"][0]:
            if flags[0] == flags[2]:
                signals.pc_wr = True
                signals.pc_src = "operand"
                signals.flush = True

            return self._done(signals)

        if opcode == OPCODE_TABLE["jump"][0]:
            signals.pc_wr = True
            signals.pc_src = "operand"
            signals.flush = True

            return self._done(signals)

        if opcode == OPCODE_TABLE["call"][0]:
            if execute_step == 0:
                signals.alu_op = "sub"
                signals.alu_src_a = "sp"
                signals.alu_src_b = "word_size"

                signals.sp_wr = True
                signals.sp_src = "alu"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.ar_wr = True
                signals.ar_src = "sp"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.dr_wr = True
                signals.dr_src = "instruction_next"

                return self._wait(signals, 3)

            if execute_step == 3:
                signals.mem_write = True

                return self._wait(signals, 4)

            if execute_step == 4:
                signals.pc_wr = True
                signals.pc_src = "operand"
                signals.flush = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["ret"][0]:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "sp"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.alu_op = "add"
                signals.alu_src_a = "sp"
                signals.alu_src_b = "word_size"

                signals.sp_wr = True
                signals.sp_src = "alu"

                return self._wait(signals, 3)

            if execute_step == 3:
                signals.pc_wr = True
                signals.pc_src = "dr"
                signals.flush = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["iret"][0]:
            signals.iret = True
            signals.flush = True

            return self._done(signals)

        if opcode == OPCODE_TABLE["halt"][0]:
            signals.halt = True

            return self._done(signals)

        if opcode == OPCODE_TABLE["push"][0]:
            if execute_step == 0:
                signals.alu_op = "sub"
                signals.alu_src_a = "sp"
                signals.alu_src_b = "word_size"

                signals.sp_wr = True
                signals.sp_src = "alu"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.ar_wr = True
                signals.ar_src = "sp"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.dr_wr = True
                signals.dr_src = "acc"

                return self._wait(signals, 3)

            if execute_step == 3:
                signals.mem_write = True

                return self._done(signals)

        if opcode == OPCODE_TABLE["pop"][0]:
            if execute_step == 0:
                signals.ar_wr = True
                signals.ar_src = "sp"

                return self._wait(signals, 1)

            if execute_step == 1:
                signals.mem_read = True
                signals.dr_wr = True
                signals.dr_src = "memory"

                return self._wait(signals, 2)

            if execute_step == 2:
                signals.acc_wr = True
                signals.acc_src = "dr"

                return self._wait(signals, 3)

            if execute_step == 3:
                signals.alu_op = "add"
                signals.alu_src_a = "sp"
                signals.alu_src_b = "word_size"

                signals.sp_wr = True
                signals.sp_src = "alu"

                return self._done(signals)

        if opcode == OPCODE_TABLE["ei"][0]:
            signals.ie_wr = True
            signals.ie_value = True

            return self._done(signals)

        if opcode == OPCODE_TABLE["di"][0]:
            signals.ie_wr = True
            signals.ie_value = False

            return self._done(signals)

        return self._done(signals)
