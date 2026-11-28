; ============================================================================
; Student Name : Mon Kendrick C. Castillo
; Date         : November 28, 2026
; Activity     : Activity 2.3 - MOV Rules and Indirect Addressing (Value Swap)
; ============================================================================
; Valid MOV forms in x86 / NASM:
;   1. MOV register, register
;   2. MOV register, immediate
;   3. MOV memory, immediate
;   4. MOV register, memory
;   5. MOV memory, register
; Note: Memory-to-memory MOV (e.g., MOV [EBX], [ESI]) is INVALID in x86 and
; must never be used; values must pass through registers.
; ============================================================================

section .data
    VAL_A       DW 111                      ; First word-sized variable
    VAL_B       DW 222                      ; Second word-sized variable
    swap_msg    DB "VAL_A and VAL_B swapped via indirect addressing.", 10
    swap_len    EQU $ - swap_msg

section .bss
    ; No uninitialized buffers needed for this swap

section .text
    global _start

_start:
    ; Load addresses of VAL_A and VAL_B into base/index registers
    mov ebx, VAL_A                          ; EBX points to VAL_A
    mov esi, VAL_B                          ; ESI points to VAL_B

    ; Swap 16-bit values using register-mediated MOV instructions
    mov ax, [ebx]                           ; load VAL_A (111) into AX via [EBX]
    mov dx, [esi]                           ; load VAL_B (222) into DX via [ESI]
    mov [ebx], dx                           ; store 222 into VAL_A via [EBX]
    mov [esi], ax                           ; store 111 into VAL_B via [ESI]

    ; Display confirmation message via sys_write
    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, swap_msg                       ; confirmation string
    mov edx, swap_len                       ; string length
    int 0x80

    ; Exit cleanly via sys_exit
    mov eax, 1                              ; sys_exit
    mov ebx, 0                              ; status 0
    int 0x80