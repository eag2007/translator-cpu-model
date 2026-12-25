system_in_buffer         .word 0
system_in_ready          .word 0
numbers                  .word 0
count                    .word 0
number                   .word 0
i                        .word 0
j                        .word 0
left                     .word 0
right                    .word 0
$tmp$                    .word 0
$tmp_address$            .word 0
array_41:
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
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
    LOAD_ADDR array_41
    STORE    numbers
    LOADI    0
    STORE    count
in_nbr_wait_42:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_42
    DI
    LOAD     system_in_buffer
    PUSH
    LOADI    0
    STORE    system_in_ready
    POP
    EI
    STORE    number
loop_43:
    LOAD     number
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      not_equal_false_46
    JUMP     not_equal_true_45
not_equal_false_46:
    LOADI    0
    JUMP     end_47
not_equal_true_45:
    LOADI    1
end_47:
    CMPI     0
    BEQ      end_44
    LOAD     count
    PUSH
    LOADI    64
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_50
    LOADI    1
    JUMP     end_51
right_false_50:
    LOADI    0
end_51:
    CMPI     0
    BEQ      if_false_48
    LOAD     numbers
    PUSH
    LOAD     count
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    PUSH
    LOAD     number
    STORE    $tmp$
    POP
    STORE    $tmp_address$
    LOAD     $tmp$
    STORE_IND $tmp_address$
    LOAD     count
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    count
    JUMP     end_49
if_false_48:
end_49:
in_nbr_wait_52:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_52
    DI
    LOAD     system_in_buffer
    PUSH
    LOADI    0
    STORE    system_in_ready
    POP
    EI
    STORE    number
    JUMP     loop_43
end_44:
    LOADI    0
    STORE    i
loop_53:
    LOAD     i
    PUSH
    LOAD     count
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_55
    LOADI    1
    JUMP     end_56
right_false_55:
    LOADI    0
end_56:
    CMPI     0
    BEQ      end_54
    LOADI    0
    STORE    j
loop_57:
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    PUSH
    LOAD     count
    PUSH
    LOAD     i
    STORE    $tmp$
    POP
    SUB      $tmp$
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_59
    LOADI    1
    JUMP     end_60
right_false_59:
    LOADI    0
end_60:
    CMPI     0
    BEQ      end_58
    LOAD     numbers
    PUSH
    LOAD     j
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    STORE    left
    LOAD     numbers
    PUSH
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    STORE    right
    LOAD     left
    PUSH
    LOAD     right
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      left_false_64
    BGE      left_true_63
left_false_64:
    LOADI    0
    JUMP     end_65
left_true_63:
    LOADI    1
end_65:
    CMPI     0
    BEQ      if_false_61
    LOAD     numbers
    PUSH
    LOAD     j
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    PUSH
    LOAD     right
    STORE    $tmp$
    POP
    STORE    $tmp_address$
    LOAD     $tmp$
    STORE_IND $tmp_address$
    LOAD     numbers
    PUSH
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    PUSH
    LOAD     left
    STORE    $tmp$
    POP
    STORE    $tmp_address$
    LOAD     $tmp$
    STORE_IND $tmp_address$
    JUMP     end_62
if_false_61:
end_62:
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    j
    JUMP     loop_57
end_58:
    LOAD     i
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    i
    JUMP     loop_53
end_54:
    LOADI    0
    STORE    i
loop_66:
    LOAD     i
    PUSH
    LOAD     count
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_68
    LOADI    1
    JUMP     end_69
right_false_68:
    LOADI    0
end_69:
    CMPI     0
    BEQ      end_67
    LOAD     numbers
    PUSH
    LOAD     i
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD     i
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    i
    JUMP     loop_66
end_67:
    HALT
