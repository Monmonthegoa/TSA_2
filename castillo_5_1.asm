; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 5.1 - Procedures and CALL/RET
section .data
    msg         DB "Reusable procedure output line.", 10
    msg_len     EQU $ - msg
section .text
    global _start
; Procedure definition (PROC/ENDP style in NASM)
display_msg:
    push eax
    push ebx
    push ecx
    push edx
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, msg_len
    int 0x80
    pop edx
    pop ecx
    pop ebx
    pop eax
    ; RET pops the return address pushed by CALL and jumps back to the
    ; instruction right after that CALL site.
    ret
_start:
    ; CALL pushes the address of the next instruction onto the stack
    ; before transferring control to display_msg.
    call display_msg
    ; Second invocation from another point to reuse display_msg
    call display_msg
    ; Terminate main flow cleanly with sys_exit (never RET from _start)
    mov eax, 1
    mov ebx, 0
    int 0x80