; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 3.5 - TEST and an Integrated Odd/Even Checker
section .data
    even_msg DB "Result is even.", 10
    even_len EQU $ - even_msg
    odd_msg  DB "Result is odd.", 10
    odd_len  EQU $ - odd_msg
section .text
    global _start
_start:
    ; Compute a value using arithmetic (14 + 5 = 19, which is odd)
    mov al, 14
    add al, 5                   ; AL = 19 (0001 0011b)
    ; TEST checks bit 0 without altering AL, unlike AND which would
    ; overwrite AL with 0 or 1 and destroy the computed value for later use.
    test al, 1
    jz is_even
is_odd:
    mov eax, 4
    mov ebx, 1
    mov ecx, odd_msg
    mov edx, odd_len
    int 0x80
    jmp exit_prog
is_even:
    mov eax, 4
    mov ebx, 1
    mov ecx, even_msg
    mov edx, even_len
    int 0x80
exit_prog:
    ; Clean exit
    mov eax, 1
    mov ebx, 0
    int 0x80