; ============================================================================
; Student Name : Mon Kendrick C. Castillo
; Date         : November 28, 2026
; Activity     : Activity 2.4 - Reserve Directives and Indexed Array Summation
; ============================================================================

ARRAY_LEN EQU 5                             ; Number of elements in array

section .data
    nums        DB 1, 2, 1, 3, 2            ; 5 byte values; sum = 9 (single digit)
    newline     DB 10                       ; Newline character for clean output

section .bss
    sum_byte    RESB 1                      ; Reserve 1 byte in .bss for numeric sum
    ascii_out   RESB 1                      ; Reserve 1 byte in .bss for ASCII digit

section .text
    global _start

_start:
    xor eax, eax                            ; Clear EAX; AL acts as running sum (0)
    xor esi, esi                            ; ESI = 0 (array index)

sum_loop:
    cmp esi, ARRAY_LEN                      ; Compare current index against length (5)
    jge store_sum                           ; Exit loop once all 5 elements are added

    ; Indexed addressing: read element at offset ESI from nums into DL
    mov dl, [nums + esi]                    ; accesses nums[ESI]
    add al, dl                              ; accumulate element into AL

    inc esi                                 ; advance index to next byte element
    jmp sum_loop                            ; repeat loop

store_sum:
    mov [sum_byte], al                      ; store numeric sum (9) in .bss

    ; Convert single-digit sum (0..9) to printable ASCII ('0'..'9')
    mov al, [sum_byte]                      ; reload numeric sum
    add al, '0'                             ; convert integer to ASCII character
    mov [ascii_out], al                     ; store ASCII character in .bss

    ; Display the ASCII digit using sys_write
    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, ascii_out                      ; pointer to ASCII character
    mov edx, 1                              ; 1 byte to print
    int 0x80

    ; Print trailing newline
    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, newline                        ; pointer to '\n'
    mov edx, 1                              ; 1 byte
    int 0x80

    ; Exit cleanly via sys_exit
    mov eax, 1                              ; sys_exit
    mov ebx, 0                              ; status 0
    int 0x80
    