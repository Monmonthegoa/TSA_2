; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 4.3 - LOOP-Driven Array Summation
section .data
    values      DB 1, 2, 1, 2, 2            ; 5 elements; sum = 8 (single digit)
    newline     DB 10
section .bss
    out_ascii   RESB 1
section .text
    global _start
_start:
    mov ecx, 5                              ; Initialize ECX with element count (5)
    xor esi, esi                            ; Start index at 0
    xor al, al                              ; Accumulate sum in AL (starts at 0)
add_loop:
    add al, [values + esi]                  ; add current array byte into AL
    inc esi                                 ; move to next element
    ; LOOP automatically decrements ECX by 1 and jumps back to add_loop
    ; whenever ECX is not zero after decrementing.
    loop add_loop
    add al, '0'                             ; convert single-digit sum (8) to ASCII '8'
    mov [out_ascii], al
    mov eax, 4
    mov ebx, 1
    mov ecx, out_ascii
    mov edx, 1
    int 0x80
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80
    mov eax, 1
    mov ebx, 0
    int 0x80