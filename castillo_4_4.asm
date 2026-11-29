; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 4.4 - ASCII Adjust for Keyboard-Style Digit Arithmetic
section .data
    ch1         DB '7'                      ; First ASCII digit character
    ch2         DB '5'                      ; Second ASCII digit character
    eq_prefix   DB "7 + 5 = "
    eq_plen     EQU $ - eq_prefix
    newline     DB 10
section .bss
    res_digits  RESB 2                      ; Stores two ASCII output digits ("12")
section .text
    global _start
_start:
    ; Convert ASCII characters ('7' and '5') to numeric values (7 and 5)
    mov al, [ch1]
    sub al, 30h                             ; AL = 7
    mov bl, [ch2]
    sub bl, 30h                             ; BL = 5
    add al, bl                              ; raw sum = 12 (0Ch)
    ; AAA adjusts AL into unpacked BCD (0..9) and increments AH if AL > 9
    ; (or AF/CF set), because raw ADD output is not valid BCD/ASCII digits.
    aaa                                     ; AH = 1 (tens), AL = 2 (ones)
    add ah, '0'                             ; convert tens digit to ASCII ('1')
    add al, '0'                             ; convert ones digit to ASCII ('2')
    mov [res_digits], ah
    mov [res_digits + 1], al
    ; Display "7 + 5 = 12\n"
    mov eax, 4
    mov ebx, 1
    mov ecx, eq_prefix
    mov edx, eq_plen
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, res_digits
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