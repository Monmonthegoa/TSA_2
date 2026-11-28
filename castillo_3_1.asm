; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 3.1 - INC/DEC and Wraparound Behavior
section .data
    inc_prefix  DB "INC from FFh wrapped to: "
    inc_plen    EQU $ - inc_prefix
    dec_prefix  DB "DEC from 00h wrapped to: "
    dec_plen    EQU $ - dec_prefix
    newline     DB 10
section .bss
    hex_out     RESB 2                      ; Holds 2 ASCII hex characters
section .text
    global _start
_start:
    ; Load 0FFh (255) into AL and increment with INC to wrap to 00h.
    ; INC and DEC do not update the Carry flag (CF), unlike ADD and SUB;
    ; keeping CF untouched avoids clobbering an earlier carry/borrow flag used
    ; by another calculation while updating a loop or index counter.
    mov al, 0FFh
    inc al
    ; Convert AL value to two ASCII hex characters in hex_out
    mov ah, al
    shr ah, 4
    cmp ah, 9
    jbe .hi_digit
    add ah, 'A' - 10
    jmp .store_hi
.hi_digit:
    add ah, '0'
.store_hi:
    mov [hex_out], ah
    and al, 0Fh
    cmp al, 9
    jbe .lo_digit
    add al, 'A' - 10
    jmp .store_lo
.lo_digit:
    add al, '0'
.store_lo:
    mov [hex_out + 1], al
    ; Print INC wraparound message and hex value
    mov eax, 4
    mov ebx, 1
    mov ecx, inc_prefix
    mov edx, inc_plen
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, hex_out
    mov edx, 2
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80
    ; Load 00h into AL and decrement with DEC to wrap to 0FFh
    mov al, 00h
    dec al
    ; Convert new AL value ("FF") into hex_out
    mov ah, al
    shr ah, 4
    cmp ah, 9
    jbe .hi_digit2
    add ah, 'A' - 10
    jmp .store_hi2
.hi_digit2:
    add ah, '0'
.store_hi2:
    mov [hex_out], ah
    and al, 0Fh
    cmp al, 9
    jbe .lo_digit2
    add al, 'A' - 10
    jmp .store_lo2
.lo_digit2:
    add al, '0'
.store_lo2:
    mov [hex_out + 1], al
    ; Print DEC wraparound message and hex value
    mov eax, 4
    mov ebx, 1
    mov ecx, dec_prefix
    mov edx, dec_plen
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, hex_out
    mov edx, 2
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80
    ; Exit cleanly via sys_exit
    mov eax, 1
    mov ebx, 0
    int 0x80