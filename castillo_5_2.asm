; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 5.2 - Stack Discipline - Preserving Registers with PUSH/POP
section .data
    write_msg   DB "Performing sys_write while preserving registers...", 10
    write_len   EQU $ - write_msg
    done_msg    DB "Original EAX, EBX, ECX, EDX values restored via LIFO POP.", 10
    done_len    EQU $ - done_msg
section .text
    global _start
_start:
    ; Load distinct values into EAX, EBX, ECX, EDX
    mov eax, 1111h
    mov ebx, 2222h
    mov ecx, 3333h
    mov edx, 4444h
    ; Push registers onto the stack before sys_write overwrites them
    push eax
    push ebx
    push ecx
    push edx
    ; First sys_write call (clobbers EAX, EBX, ECX, EDX)
    mov eax, 4
    mov ebx, 1
    mov ecx, write_msg
    mov edx, write_len
    int 0x80
    ; Because the stack is LIFO (last in, first out), EDX was pushed last
    ; and must be popped first, followed by ECX, EBX, and EAX.
    pop edx
    pop ecx
    pop ebx
    pop eax
    ; Second sys_write confirmation message
    mov eax, 4
    mov ebx, 1
    mov ecx, done_msg
    mov edx, done_len
    int 0x80
    ; Clean exit
    mov eax, 1
    mov ebx, 0
    int 0x80