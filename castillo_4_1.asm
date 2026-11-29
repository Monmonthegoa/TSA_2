; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 4.1 - CMP and Signed Conditional Jumps
section .data
    num1        DB -15                      ; Signed value #1
    num2        DB 42                       ; Signed value #2 (largest)
    num3        DB 8                        ; Signed value #3
    msg_num1    DB "Largest signed value is NUM1.", 10
    len_num1    EQU $ - msg_num1
    msg_num2    DB "Largest signed value is NUM2.", 10
    len_num2    EQU $ - msg_num2
    msg_num3    DB "Largest signed value is NUM3.", 10
    len_num3    EQU $ - msg_num3
section .text
    global _start
_start:
    ; Start assuming num1 is the largest in AL; use signed jump JG (not JA)
    ; because num1 is negative (-15), and JA treats high-bit values as large
    ; unsigned numbers instead of comparing signed magnitudes.
    mov al, [num1]
    mov bl, 1                               ; 1 = NUM1 currently largest
    ; Compare current largest (AL) against num2 using signed comparison
    cmp al, [num2]
    jg check_num3                           ; jump if AL > num2 (signed)
    mov al, [num2]
    mov bl, 2                               ; 2 = NUM2 currently largest
check_num3:
    ; Compare current largest (AL) against num3 using signed comparison
    cmp al, [num3]
    jg print_result                         ; jump if AL > num3 (signed)
    mov al, [num3]
    mov bl, 3                               ; 3 = NUM3 currently largest
print_result:
    cmp bl, 1
    je show_1
    cmp bl, 2
    je show_2
show_3:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_num3
    mov edx, len_num3
    int 0x80
    jmp exit_prog
show_2:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_num2
    mov edx, len_num2
    int 0x80
    jmp exit_prog
show_1:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_num1
    mov edx, len_num1
    int 0x80
exit_prog:
    mov eax, 1
    mov ebx, 0
    int 0x80