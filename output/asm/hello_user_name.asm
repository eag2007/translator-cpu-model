system_in_buffer         .word 0
system_in_ready          .word 0
name                     .word 0
$tmp$                    .word 0
$tmp_address$            .word 0
print_str_ptr_41:
.word                    0
string_44:
.word                    87
.word                    104
.word                    97
.word                    116
.word                    32
.word                    105
.word                    115
.word                    32
.word                    121
.word                    111
.word                    117
.word                    114
.word                    32
.word                    110
.word                    97
.word                    109
.word                    101
.word                    63
.word                    10
.word                    0
input_str_45:
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
.word                    0
print_str_ptr_48:
.word                    0
string_51:
.word                    72
.word                    101
.word                    108
.word                    108
.word                    111
.word                    32
.word                    0
print_str_ptr_52:
.word                    0
print_str_ptr_55:
.word                    0
string_58:
.word                    33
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
    LOAD_ADDR string_44
    STORE    print_str_ptr_41
print_str_loop_42:
    LOAD_IND print_str_ptr_41
    CMPI     0
    BEQ      print_str_end_43
    STORE    4
    LOAD     print_str_ptr_41
    ADDI     4
    STORE    print_str_ptr_41
    JUMP     print_str_loop_42
print_str_end_43:
    LOAD_ADDR input_str_45
    STORE    $tmp_address$
    LOADI    5
    STORE    $tmp$
input_loop_46:
    LOAD     $tmp$
    CMPI     0
    BEQ      input_loop_46_end
in_nbr_wait_47:
    LOAD     system_in_ready
    CMPI     0
    BEQ      in_nbr_wait_47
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
    JUMP     input_loop_46
input_loop_46_end:
    LOAD_ADDR input_str_45
    STORE    name
    LOAD_ADDR string_51
    STORE    print_str_ptr_48
print_str_loop_49:
    LOAD_IND print_str_ptr_48
    CMPI     0
    BEQ      print_str_end_50
    STORE    4
    LOAD     print_str_ptr_48
    ADDI     4
    STORE    print_str_ptr_48
    JUMP     print_str_loop_49
print_str_end_50:
    LOAD     name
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
    LOAD_ADDR string_58
    STORE    print_str_ptr_55
print_str_loop_56:
    LOAD_IND print_str_ptr_55
    CMPI     0
    BEQ      print_str_end_57
    STORE    4
    LOAD     print_str_ptr_55
    ADDI     4
    STORE    print_str_ptr_55
    JUMP     print_str_loop_56
print_str_end_57:
    HALT
