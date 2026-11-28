; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 3.2 - ADD/SUB and Carry-Flag Overflow Detection
section .data
    cf_set_msg   DB "ADD 250 + 10 set Carry Flag (unsigned 8-bit overflow past 255).", 10
    cf_set_len   EQU $ - cf_set_msg
    cf_clear_msg DB "ADD did not set Carry Flag.", 10
    cf_clear_len EQU $ - cf_clear_msg
    sub_ok_msg   DB "SUB 20 - 5 completed with Carry Flag clear (no borrow).", 10
    sub_ok_len   EQU $ - sub_ok_msg
section .text
    global _start
_start:
    ; Load 250 into AL and add 10; 260 exceeds 8-bit unsigned max (255),
    ; so CF is set to indicate unsigned overflow (wrapped result in AL = 4).
    mov al, 250
    add al, 10
    jc carry_is_set
    mov eax, 4
    mov ebx, 1
    mov ecx, cf_clear_msg
    mov edx, cf_clear_len
    int 0x80
    jmp do_sub
carry_is_set:
    mov eax, 4
    mov ebx, 1
    mov ecx, cf_set_msg
    mov edx, cf_set_len
    int 0x80
do_sub:
    ; Subtract 5 from 20; no borrow occurs so CF stays clear (AL = 15)
    mov al, 20
    sub al, 5
    mov eax, 4
    mov ebx, 1
    mov ecx, sub_ok_msg
    mov edx, sub_ok_len
    int 0x80
    ; Clean exit
    mov eax, 1
    mov ebx, 0
    int 0x80