; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 3.3 - MUL/IMUL and DIV/IDIV - Signed vs. Unsigned
section .data
    ; For 8-bit operands: MUL and IMUL multiply AL by r/m8 and store the
    ; 16-bit product in AX; 8-bit DIV divides AX by r/m8, placing the
    ; quotient in AL and the remainder in AH.
    mul_msg DB "MUL 20 * 15 -> AX = 300", 10
    mul_len EQU $ - mul_msg
    imul_msg DB "IMUL (-6) * 4 -> AX = -24 (MUL would treat -6 as 250 unsigned)", 10
    imul_len EQU $ - imul_msg
    div_msg DB "DIV 23 / 5 -> Quotient (AL) = 4, Remainder (AH) = 3", 10
    div_len EQU $ - div_msg
section .text
    global _start
_start:
    ; Unsigned multiplication: 20 * 15 = 300 in AX
    mov al, 20
    mov bl, 15
    mul bl
    mov eax, 4
    mov ebx, 1
    mov ecx, mul_msg
    mov edx, mul_len
    int 0x80
    ; Signed multiplication: (-6) * 4 = -24 in AX; MUL would interpret -6
    ; (0FAh) as unsigned 250 and produce 250 * 4 = 1000 instead of -24.
    mov al, -6
    mov bl, 4
    imul bl
    mov eax, 4
    mov ebx, 1
    mov ecx, imul_msg
    mov edx, imul_len
    int 0x80
    ; Unsigned division: 23 / 5 -> AL = 4 (quotient), AH = 3 (remainder)
    mov ax, 23
    mov bl, 5
    div bl
    mov eax, 4
    mov ebx, 1
    mov ecx, div_msg
    mov edx, div_len
    int 0x80
    ; Clean exit
    mov eax, 1
    mov ebx, 0
    int 0x80