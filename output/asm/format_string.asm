system_in_buffer         .word 0
system_in_ready          .word 0
fmt                      .word 0
i                        .word 0
c                        .word 0
j                        .word 0
left                     .word 0
width                    .word 0
number                   .word 0
length                   .word 0
spaces                   .word 0
$tmp$                    .word 0
$tmp_address$            .word 0
input_str_65:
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
    LOADI    0
    STORE    length
loop_36:
    LOAD_SP  4
    PUSH
    LOAD     length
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
    LOAD     length
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    length
    JUMP     loop_36
end_37:
    LOAD     length
    RET
end_35:
    JUMP     end_41
$func_is_digit:
    LOADI    0
    PUSH
    LOADI    0
    STORE_SP 0
    LOAD_SP  8
    PUSH
    LOADI    48
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      lefteq_true_44
    LOADI    0
    JUMP     end_45
lefteq_true_44:
    LOADI    1
end_45:
    CMPI     0
    BEQ      if_false_42
    LOAD_SP  8
    PUSH
    LOADI    57
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      lefteq_true_48
    BGE      lefteq_false_49
lefteq_true_48:
    LOADI    1
    JUMP     end_50
lefteq_false_49:
    LOADI    0
end_50:
    CMPI     0
    BEQ      if_false_46
    LOADI    1
    STORE_SP 0
    JUMP     end_47
if_false_46:
end_47:
    JUMP     end_43
if_false_42:
end_43:
    LOAD_SP  0
    STORE    $tmp$
    POP
    LOAD     $tmp$
    RET
end_41:
    JUMP     end_51
$func_number_length:
    LOADI    0
    LOADI    1
    STORE    length
    LOAD_SP  4
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      right_false_54
    LOADI    1
    JUMP     end_55
right_false_54:
    LOADI    0
end_55:
    CMPI     0
    BEQ      if_false_52
    LOADI    2
    STORE    length
    JUMP     end_53
if_false_52:
end_53:
loop_56:
    LOAD_SP  4
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    CMP      $tmp$
    BGE      lefteq_true_58
    LOADI    0
    JUMP     end_59
lefteq_true_58:
    LOADI    1
end_59:
    CMPI     0
    BEQ      end_57
    LOAD_SP  4
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE_SP 4
    LOAD     length
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    length
    JUMP     loop_56
end_57:
loop_60:
    LOAD_SP  4
    PUSH
    LOADI    -10
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      lefteq_true_62
    BGE      lefteq_false_63
lefteq_true_62:
    LOADI    1
    JUMP     end_64
lefteq_false_63:
    LOADI    0
end_64:
    CMPI     0
    BEQ      end_61
    LOAD_SP  4
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE_SP 4
    LOAD     length
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    length
    JUMP     loop_60
end_61:
    LOAD     length
    RET
end_51:
    LOAD_ADDR input_str_65
    STORE    $tmp_address$
    LOADI    10
    STORE    $tmp$
input_loop_66:
    LOAD     $tmp$
    CMPI     0
    BEQ      input_loop_66_end
in_nbr_wait_67:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_67
    DI
    LOAD     system_in_buffer
    PUSH
    LOADI    0
    STORE    system_in_ready
    POP
    EI
    STORE_IND $tmp_address$
    LOAD     $tmp_address$
    ADDI     4
    STORE    $tmp_address$
    LOAD     $tmp$
    SUBI     1
    STORE    $tmp$
    JUMP     input_loop_66
input_loop_66_end:
    LOAD_ADDR input_str_65
    STORE    fmt
    LOADI    0
    STORE    i
loop_68:
    LOAD     fmt
    PUSH
    LOAD     i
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
    BEQ      not_equal_false_71
    JUMP     not_equal_true_70
not_equal_false_71:
    LOADI    0
    JUMP     end_72
not_equal_true_70:
    LOADI    1
end_72:
    CMPI     0
    BEQ      end_69
    LOAD     fmt
    PUSH
    LOAD     i
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    STORE    c
    LOAD     c
    PUSH
    LOADI    37
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_75
    JUMP     equal_false_76
equal_true_75:
    LOADI    1
    JUMP     end_77
equal_false_76:
    LOADI    0
    JUMP     end_77
end_77:
    CMPI     0
    BEQ      if_false_73
    LOAD     i
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    j
    LOADI    0
    STORE    left
    LOADI    0
    STORE    width
    LOAD     fmt
    PUSH
    LOAD     j
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    PUSH
    LOADI    45
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_80
    JUMP     equal_false_81
equal_true_80:
    LOADI    1
    JUMP     end_82
equal_false_81:
    LOADI    0
    JUMP     end_82
end_82:
    CMPI     0
    BEQ      if_false_78
    LOADI    1
    STORE    left
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    j
    JUMP     end_79
if_false_78:
end_79:
loop_83:
    LOAD     fmt
    PUSH
    LOAD     j
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    PUSH
    CALL     $func_is_digit
    STORE    $tmp$
    POP
    LOAD     $tmp$
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_85
    JUMP     equal_false_86
equal_true_85:
    LOADI    1
    JUMP     end_87
equal_false_86:
    LOADI    0
    JUMP     end_87
end_87:
    CMPI     0
    BEQ      end_84
    LOAD     width
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    MUL      $tmp$
    PUSH
    LOAD     fmt
    PUSH
    LOAD     j
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    PUSH
    LOADI    48
    STORE    $tmp$
    POP
    SUB      $tmp$
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    width
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    j
    JUMP     loop_83
end_84:
    LOAD     fmt
    PUSH
    LOAD     j
    MULI     4
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    LOAD_IND $tmp$
    PUSH
    LOADI    100
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_90
    JUMP     equal_false_91
equal_true_90:
    LOADI    1
    JUMP     end_92
equal_false_91:
    LOADI    0
    JUMP     end_92
end_92:
    CMPI     0
    BEQ      if_false_88
in_nbr_wait_93:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_93
    DI
    LOAD     system_in_buffer
    PUSH
    LOADI    0
    STORE    system_in_ready
    POP
    EI
    STORE    number
    LOAD     number
    PUSH
    CALL     $func_number_length
    STORE    $tmp$
    POP
    LOAD     $tmp$
    STORE    length
    LOAD     width
    PUSH
    LOAD     length
    STORE    $tmp$
    POP
    SUB      $tmp$
    STORE    spaces
    LOAD     left
    PUSH
    LOADI    0
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_96
    JUMP     equal_false_97
equal_true_96:
    LOADI    1
    JUMP     end_98
equal_false_97:
    LOADI    0
    JUMP     end_98
end_98:
    CMPI     0
    BEQ      if_false_94
    LOAD     spaces
repeat_check_99:
    CMPI     0
    BEQ      end_101
    BGE      repeat_loop_100
    JUMP     end_101
repeat_loop_100:
    PUSH
    LOADI    32
    STORE    4
    POP
    SUBI     1
    JUMP     repeat_check_99
end_101:
    JUMP     end_95
if_false_94:
end_95:
    LOAD     number
    PUSH
    CALL     $func_print_smart_inline
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD     left
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_104
    JUMP     equal_false_105
equal_true_104:
    LOADI    1
    JUMP     end_106
equal_false_105:
    LOADI    0
    JUMP     end_106
end_106:
    CMPI     0
    BEQ      if_false_102
    LOAD     spaces
repeat_check_107:
    CMPI     0
    BEQ      end_109
    BGE      repeat_loop_108
    JUMP     end_109
repeat_loop_108:
    PUSH
    LOADI    32
    STORE    4
    POP
    SUBI     1
    JUMP     repeat_check_107
end_109:
    JUMP     end_103
if_false_102:
end_103:
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    i
    JUMP     end_89
if_false_88:
    LOADI    -1
    PUSH
    CALL     $func_print_smart_inline
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOADI    10
    STORE    i
end_89:
    JUMP     end_74
if_false_73:
    LOAD     c
    STORE    4
    LOAD     i
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    i
end_74:
    JUMP     loop_68
end_69:
    HALT
