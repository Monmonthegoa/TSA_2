; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 5.5 - Dynamic Memory Allocation with sys_brk
section .data
    ok_msg      DB "Memory allocated successfully!", 10
    ok_len      EQU $ - ok_msg
    err_msg     DB "Memory allocation failed (negative return in EAX).", 10
    err_len     EQU $ - err_msg
section .bss
    cur_brk     RESB 4                      ; Stores initial program break address
section .text
    global _start
_start:
    ; Query current program break address using sys_brk (EAX=45, EBX=0)
    mov eax, 45
    xor ebx, ebx
    int 0x80
    mov [cur_brk], eax                      ; save current highest address
    ; Request 4096 additional bytes by passing (cur_brk + 4096) in EBX
    mov ebx, [cur_brk]
    add ebx, 4096
    mov eax, 45
    int 0x80
    ; A negative return value in EAX indicates the kernel rejected or failed
    ; the requested break/allocation rather than returning a valid address.
    cmp eax, 0
    jl alloc_failed
    mov eax, 4
    mov ebx, 1
    mov ecx, ok_msg
    mov edx, ok_len
    int 0x80
    jmp exit_prog
alloc_failed:
    mov eax, 4
    mov ebx, 1
    mov ecx, err_msg
    mov edx, err_len
    int 0x80
exit_prog:
    mov eax, 1
    mov ebx, 0
    int 0x80