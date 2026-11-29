; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 5.3 - Recursion - Factorial with a Base Case
section .data
    prefix_msg  DB "4! = "
    prefix_len  EQU $ - prefix_msg
    newline     DB 10
section .bss
    out_buf     RESB 2                      ; Stores two ASCII digits ("24")
section .text
    global _start
; Recursive procedure: computes EAX = n! given input EAX = n
factorial:
    ; Base case check BEFORE making another recursive call: if n <= 1 (0! or 1!),
    ; return 1 immediately. Without this base case, factorial would call itself
    ; endlessly and keep pushing return addresses until stack exhaustion.
    cmp eax, 1
    jbe .base_case
    push eax                                ; save current n on stack
    dec eax                                 ; compute (n - 1)
    call factorial                          ; recursive call: EAX = (n - 1)!
    pop ebx                                 ; restore n into EBX
    mul ebx                                 ; EAX = (n - 1)! * n
    ret
.base_case:
    mov eax, 1
    ret
_start:
    mov eax, 4                              ; Compute 4! = 24
    call factorial                          ; Result in EAX = 24
    ; Convert 24 into two ASCII characters ('2' and '4')
    xor edx, edx
    mov ebx, 10
    div ebx                                 ; EAX = 2 (quotient), EDX = 4 (remainder)
    add al, '0'
    add dl, '0'
    mov [out_buf], al
    mov [out_buf + 1], dl
    mov eax, 4
    mov ebx, 1
    mov ecx, prefix_msg
    mov edx, prefix_len
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, out_buf
    mov edx, 2
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80
    mov eax, 1
    mov ebx, 0
    int 0x80