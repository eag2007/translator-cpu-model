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
input_str_67:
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
    LOAD_SP  4
    STORE_SP 4
do_check_56:
    LOAD_SP  4
    PUSH
    LOADI    10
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
    BEQ      do_loop_57
    LOADI    0
    JUMP     do_end_58
do_loop_57:
    LOAD     length
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    length
    LOAD_SP  4
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE_SP 4
    JUMP     do_check_56
do_end_58:
    LOAD_SP  4
    STORE_SP 4
do_check_61:
    LOAD_SP  4
    PUSH
    LOADI    -10
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      left_false_65
    BGE      left_true_64
left_false_65:
    LOADI    0
    JUMP     end_66
left_true_64:
    LOADI    1
end_66:
    CMPI     0
    BEQ      do_loop_62
    LOADI    0
    JUMP     do_end_63
do_loop_62:
    LOAD     length
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    length
    LOAD_SP  4
    PUSH
    LOADI    10
    STORE    $tmp$
    POP
    DIV      $tmp$
    STORE_SP 4
    JUMP     do_check_61
do_end_63:
    LOAD     length
    RET
end_51:
    LOAD_ADDR input_str_67
    STORE    $tmp_address$
    LOADI    10
    STORE    $tmp$
input_loop_68:
    LOAD     $tmp$
    CMPI     0
    BEQ      input_loop_68_end
in_nbr_wait_69:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_69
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
    JUMP     input_loop_68
input_loop_68_end:
    LOAD_ADDR input_str_67
    STORE    fmt
    LOADI    0
    STORE    i
do_check_70:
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
    BEQ      equal_true_73
    JUMP     equal_false_74
equal_true_73:
    LOADI    1
    JUMP     end_75
equal_false_74:
    LOADI    0
    JUMP     end_75
end_75:
    CMPI     0
    BEQ      do_loop_71
    LOADI    0
    JUMP     do_end_72
do_loop_71:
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
    BEQ      equal_true_78
    JUMP     equal_false_79
equal_true_78:
    LOADI    1
    JUMP     end_80
equal_false_79:
    LOADI    0
    JUMP     end_80
end_80:
    CMPI     0
    BEQ      if_false_76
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
    BEQ      equal_true_83
    JUMP     equal_false_84
equal_true_83:
    LOADI    1
    JUMP     end_85
equal_false_84:
    LOADI    0
    JUMP     end_85
end_85:
    CMPI     0
    BEQ      if_false_81
    LOADI    1
    STORE    left
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    j
    JUMP     end_82
if_false_81:
end_82:
    LOAD     j
    STORE    j
do_check_86:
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
    BEQ      not_equal_false_90
    JUMP     not_equal_true_89
not_equal_false_90:
    LOADI    0
    JUMP     end_91
not_equal_true_89:
    LOADI    1
end_91:
    CMPI     0
    BEQ      do_loop_87
    LOADI    0
    JUMP     do_end_88
do_loop_87:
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
    JUMP     do_check_86
do_end_88:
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
    BEQ      equal_true_94
    JUMP     equal_false_95
equal_true_94:
    LOADI    1
    JUMP     end_96
equal_false_95:
    LOADI    0
    JUMP     end_96
end_96:
    CMPI     0
    BEQ      if_false_92
in_nbr_wait_97:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_97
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
    BEQ      equal_true_100
    JUMP     equal_false_101
equal_true_100:
    LOADI    1
    JUMP     end_102
equal_false_101:
    LOADI    0
    JUMP     end_102
end_102:
    CMPI     0
    BEQ      if_false_98
    LOAD     spaces
repeat_check_103:
    CMPI     0
    BEQ      end_105
    BGE      repeat_loop_104
    JUMP     end_105
repeat_loop_104:
    PUSH
    LOADI    32
    STORE    4
    POP
    SUBI     1
    JUMP     repeat_check_103
end_105:
    JUMP     end_99
if_false_98:
end_99:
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
    BEQ      equal_true_108
    JUMP     equal_false_109
equal_true_108:
    LOADI    1
    JUMP     end_110
equal_false_109:
    LOADI    0
    JUMP     end_110
end_110:
    CMPI     0
    BEQ      if_false_106
    LOAD     spaces
repeat_check_111:
    CMPI     0
    BEQ      end_113
    BGE      repeat_loop_112
    JUMP     end_113
repeat_loop_112:
    PUSH
    LOADI    32
    STORE    4
    POP
    SUBI     1
    JUMP     repeat_check_111
end_113:
    JUMP     end_107
if_false_106:
end_107:
    LOAD     j
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    i
    JUMP     end_93
if_false_92:
    LOADI    -1
    PUSH
    CALL     $func_print_smart_inline
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOADI    10
    STORE    i
end_93:
    JUMP     end_77
if_false_76:
    LOAD     c
    STORE    4
    LOAD     i
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    i
end_77:
    LOAD     i
    STORE    i
    JUMP     do_check_70
do_end_72:
    HALT
