; ============================================================================
; Student Name : Mon Kendrick C. Castillo
; Date         : November 28, 2026
; Activity     : Activity 2.2 - Type Specifiers and Direct-Offset Addressing
; ============================================================================

section .data
    scores      DB 88, 91, 75, 100, 82      ; Table of 5 byte-sized values
    confirm_msg DB "Scores accessed and updated using direct-offset and BYTE specifier.", 10
    confirm_len EQU $ - confirm_msg

section .bss
    scratch_byte RESB 1                     ; Target byte for immediate write via register

section .text
    global _start

_start:
    ; Direct-offset addressing: access 3rd element (index 2 -> value 75)
    mov al, [scores + 2]                    ; accesses scores[2] (75)

    ; Direct-offset addressing: access 5th element (index 4 -> value 82)
    mov ah, scores[4]                       ; accesses scores[4] (82)

    ; Indirect addressing + explicit BYTE specifier:
    ; [EBX] alone has no size when paired with immediate 95; BYTE tells NASM
    ; to write a 1-byte value rather than guessing 16-bit or 32-bit width.
    mov ebx, scratch_byte                   ; load address of scratch_byte into EBX
    mov byte [ebx], 95                      ; unambiguous 1-byte immediate write

    ; Display confirmation message via sys_write
    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, confirm_msg                    ; confirmation string address
    mov edx, confirm_len                    ; confirmation string length
    int 0x80

    ; Exit cleanly via sys_exit
    mov eax, 1                              ; sys_exit
    mov ebx, 0                              ; status 0
    int 0x80