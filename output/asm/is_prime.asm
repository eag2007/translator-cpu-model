system_in_buffer         .word 0
system_in_ready          .word 0
n                        .word 0
result                   .word 0
i                        .word 0
$tmp$                    .word 0
$tmp_address$            .word 0
_start:
    DI
    LOADI    0
    STORE    system_in_buffer
    LOADI    0
    STORE    system_in_ready
    EI
    JUMP     end_0
$func_irq_input:
    LOAD     $tmp$
    PUSH
    LOAD     $tmp_address$
    PUSH
    LOADI    0
    DI
    LOADI    0
    PUSH
    LOADI    0
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    STORE    system_in_buffer
    LOADI    1
    STORE    system_in_ready
    POP
    STORE    $tmp_address$
    POP
    STORE    $tmp$
    IRET
end_0:
    JUMP     end_1
$func_print_smart:
    LOADI    0
    PUSH
    LOAD_SP  8
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_4
    LOADI    1
    JUMP     end_5
right_false_4:
    LOADI    0
end_5:
    CMPI     0
    BEQ      if_false_2
    LOADI    45
    STORE    4
    LOADI    0
    PUSH
    LOAD_SP  12
    STORE    $tmp$
    POP
    SUB      $tmp$
    STORE_SP 8
    JUMP     end_3
if_false_2:
end_3:
    LOADI    1
    STORE_SP 0
loop_6:
    LOAD_SP  8
    PUSH
    LOAD_SP  4
    STORE    $tmp$
    POP
    DIV      $tmp$
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      lefteq_true_8
    LOADI    0
    JUMP     end_9
lefteq_true_8:
    LOADI    1
end_9:
    CMPI     0
    BEQ      end_7
    LOAD_SP  0
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    MUL      $tmp$
    STORE_SP 0
    JUMP     loop_6
end_7:
loop_10:
    LOAD_SP  0
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      left_false_13
    BGE      left_true_12
left_false_13:
    LOADI    0
    JUMP     end_14
left_true_12:
    LOADI    1
end_14:
    CMPI     0
    BEQ      end_11
    LOAD_SP  8
    PUSH
    LOAD_SP  4
    STORE    $tmp$
    POP
    DIV      $tmp$
    PUSH
    LOADI    48
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    4
    LOAD_SP  8
    PUSH
    LOAD_SP  4
    STORE    $tmp$
    POP
    MOD      $tmp$
    STORE_SP 8
    LOAD_SP  0
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE_SP 0
    LOAD_SP  0
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      left_false_18
    BGE      left_true_17
left_false_18:
    LOADI    0
    JUMP     end_19
left_true_17:
    LOADI    1
end_19:
    CMPI     0
    BEQ      if_false_15
    LOADI    0
    JUMP     end_16
if_false_15:
end_16:
    JUMP     loop_10
end_11:
    LOADI    10
    STORE    4
    STORE    $tmp$
    POP
    LOAD     $tmp$
    RET
end_1:
    JUMP     end_20
$func_print_smart_inline:
    LOADI    0
    PUSH
    LOAD_SP  8
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_23
    LOADI    1
    JUMP     end_24
right_false_23:
    LOADI    0
end_24:
    CMPI     0
    BEQ      if_false_21
    LOADI    45
    STORE    4
    JUMP     end_22
if_false_21:
    LOADI    0
    PUSH
    LOAD_SP  12
    STORE    $tmp$
    POP
    SUB      $tmp$
    STORE_SP 8
end_22:
    LOADI    1
    STORE_SP 0
loop_25:
    LOAD_SP  8
    PUSH
    LOAD_SP  4
    STORE    $tmp$
    POP
    DIV      $tmp$
    PUSH
    LOADI    -10
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      lefteq_true_27
    BGE      lefteq_false_28
lefteq_true_27:
    LOADI    1
    JUMP     end_29
lefteq_false_28:
    LOADI    0
end_29:
    CMPI     0
    BEQ      end_26
    LOAD_SP  0
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    MUL      $tmp$
    STORE_SP 0
    JUMP     loop_25
end_26:
loop_30:
    LOAD_SP  0
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      left_false_33
    BGE      left_true_32
left_false_33:
    LOADI    0
    JUMP     end_34
left_true_32:
    LOADI    1
end_34:
    CMPI     0
    BEQ      end_31
    LOADI    0
    PUSH
    LOAD_SP  12
    PUSH
    LOAD_SP  8
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE    $tmp$
    POP
    SUB      $tmp$
    PUSH
    LOADI    48
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    4
    LOAD_SP  8
    PUSH
    LOAD_SP  4
    STORE    $tmp$
    POP
    MOD      $tmp$
    STORE_SP 8
    LOAD_SP  0
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE_SP 0
    JUMP     loop_30
end_31:
    STORE    $tmp$
    POP
    LOAD     $tmp$
    RET
end_20:
    JUMP     end_35
$func_len:
    LOADI    0
    PUSH
    LOADI    0
    STORE_SP 0
loop_36:
    LOAD_SP  8
    PUSH
    LOAD_SP  4
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      not_equal_false_39
    JUMP     not_equal_true_38
not_equal_false_39:
    LOADI    0
    JUMP     end_40
not_equal_true_38:
    LOADI    1
end_40:
    CMPI     0
    BEQ      end_37
    LOAD_SP  0
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE_SP 0
    JUMP     loop_36
end_37:
    LOAD_SP  0
    STORE    $tmp$
    POP
    LOAD     $tmp$
    RET
end_35:
in_nbr_wait_41:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_41
    DI
    LOAD     system_in_buffer
    PUSH
    LOADI    0
    STORE    system_in_ready
    POP
    EI
    STORE    n
    LOADI    1
    STORE    result
    LOAD     n
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_44
    LOADI    1
    JUMP     end_45
right_false_44:
    LOADI    0
end_45:
    CMPI     0
    BEQ      if_false_42
    LOADI    -1
    STORE    result
    JUMP     end_43
if_false_42:
    LOAD     n
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_48
    JUMP     equal_false_49
equal_true_48:
    LOADI    1
    JUMP     end_50
equal_false_49:
    LOADI    0
    JUMP     end_50
end_50:
    CMPI     0
    BEQ      if_false_46
    LOADI    0
    STORE    result
    JUMP     end_47
if_false_46:
    LOADI    2
    STORE    i
do_check_51:
    LOAD     i
    PUSH
    LOAD     n
    PUSH
    LOAD     i
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      left_false_55
    BGE      left_true_54
left_false_55:
    LOADI    0
    JUMP     end_56
left_true_54:
    LOADI    1
end_56:
    CMPI     0
    BEQ      do_loop_52
    LOADI    0
    JUMP     do_end_53
do_loop_52:
    LOAD     n
    PUSH
    LOAD     i
    STORE    $tmp$
    POP
    MOD      $tmp$
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_59
    JUMP     equal_false_60
equal_true_59:
    LOADI    1
    JUMP     end_61
equal_false_60:
    LOADI    0
    JUMP     end_61
end_61:
    CMPI     0
    BEQ      if_false_57
    LOADI    0
    STORE    result
    LOAD     n
    STORE    i
    JUMP     end_58
if_false_57:
end_58:
    LOAD     i
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    i
    JUMP     do_check_51
do_end_53:
end_47:
end_43:
    LOAD     result
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    HALT
