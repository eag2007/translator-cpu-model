system_in_buffer         .word 0
system_in_ready          .word 0
x                        .word 0
y                        .word 0
sum                      .word 0
a                        .word 0
b                        .word 0
maximum                  .word 0
nested                   .word 0
$tmp$                    .word 0
$tmp_address$            .word 0
print_str_ptr_52:
.word                    0
string_55:
.word                    120
.word                    44
.word                    32
.word                    121
.word                    58
.word                    32
.word                    0
print_str_ptr_56:
.word                    0
string_59:
.word                    97
.word                    44
.word                    32
.word                    98
.word                    44
.word                    32
.word                    115
.word                    117
.word                    109
.word                    58
.word                    32
.word                    0
print_str_ptr_60:
.word                    0
string_63:
.word                    109
.word                    97
.word                    120
.word                    105
.word                    109
.word                    117
.word                    109
.word                    58
.word                    32
.word                    0
print_str_ptr_64:
.word                    0
string_67:
.word                    110
.word                    101
.word                    115
.word                    116
.word                    101
.word                    100
.word                    58
.word                    32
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
    LOADI    13
    STORE    y
    STORE    x
    LOAD     x
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOADI    13
    STORE    y
    STORE    x
    LOADI    7
    STORE    a
    PUSH
    LOADI    2
    PUSH
    LOADI    3
    STORE    b
    STORE    $tmp$
    POP
    MUL      $tmp$
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    sum
    LOAD     x
    PUSH
    LOAD     a
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      left_false_44
    BGE      left_true_43
left_false_44:
    LOADI    0
    JUMP     end_45
left_true_43:
    LOADI    1
end_45:
    CMPI     0
    BEQ      if_false_41
    LOAD     x
    JUMP     end_42
if_false_41:
    LOAD     a
end_42:
    STORE    maximum
    JUMP     end_46
$func_twice_plus_one:
    LOADI    0
    PUSH
    LOAD_SP  8
    PUSH
    LOADI    2
    STORE    $tmp$
    POP
    MUL      $tmp$
    STORE_SP 0
    LOAD_SP  0
    PUSH
    LOADI    1
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    $tmp$
    POP
    LOAD     $tmp$
    RET
end_46:
    LOAD     a
    PUSH
    CALL     $func_twice_plus_one
    STORE    $tmp$
    POP
    LOAD     $tmp$
    PUSH
    LOAD     x
    PUSH
    LOAD     y
    STORE    $tmp$
    POP
    CMP      $tmp$
    BEQ      equal_true_49
    JUMP     equal_false_50
equal_true_49:
    LOADI    1
    JUMP     end_51
equal_false_50:
    LOADI    0
    JUMP     end_51
end_51:
    CMPI     0
    BEQ      if_false_47
    LOADI    100
    JUMP     end_48
if_false_47:
    LOADI    0
end_48:
    STORE    $tmp$
    POP
    ADD      $tmp$
    STORE    nested
    LOAD_ADDR string_55
    STORE    print_str_ptr_52
print_str_loop_53:
    LOAD_IND print_str_ptr_52
    CMPI     0
    BEQ      print_str_end_54
    STORE    4
    LOAD     print_str_ptr_52
    ADDI     4
    STORE    print_str_ptr_52
    JUMP     print_str_loop_53
print_str_end_54:
    LOAD     x
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD     y
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD_ADDR string_59
    STORE    print_str_ptr_56
print_str_loop_57:
    LOAD_IND print_str_ptr_56
    CMPI     0
    BEQ      print_str_end_58
    STORE    4
    LOAD     print_str_ptr_56
    ADDI     4
    STORE    print_str_ptr_56
    JUMP     print_str_loop_57
print_str_end_58:
    LOAD     a
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD     b
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD     sum
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD_ADDR string_63
    STORE    print_str_ptr_60
print_str_loop_61:
    LOAD_IND print_str_ptr_60
    CMPI     0
    BEQ      print_str_end_62
    STORE    4
    LOAD     print_str_ptr_60
    ADDI     4
    STORE    print_str_ptr_60
    JUMP     print_str_loop_61
print_str_end_62:
    LOAD     maximum
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    LOAD_ADDR string_67
    STORE    print_str_ptr_64
print_str_loop_65:
    LOAD_IND print_str_ptr_64
    CMPI     0
    BEQ      print_str_end_66
    STORE    4
    LOAD     print_str_ptr_64
    ADDI     4
    STORE    print_str_ptr_64
    JUMP     print_str_loop_65
print_str_end_66:
    LOAD     nested
    PUSH
    CALL     $func_print_smart
    STORE    $tmp$
    POP
    LOAD     $tmp$
    HALT
