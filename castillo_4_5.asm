; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 4.5 - String Comparison with CMPSB and REPE
STR_LEN EQU 5                               ; Equal length of both strings
section .data
    str1        DB "HELLO"
    str2        DB "HELLO"
    match_msg   DB "Strings match.", 10
    match_len   EQU $ - match_msg
    diff_msg    DB "Strings differ.", 10
    diff_len    EQU $ - diff_msg
section .text
    global _start
_start:
    ; CLD clears the Direction Flag (DF=0) so ESI and EDI increment forward
    ; through memory after each byte comparison rather than decrementing.
    cld
    mov esi, str1                           ; pointer to first string
    mov edi, str2                           ; pointer to second string
    mov ecx, STR_LEN                        ; maximum bytes to compare
    ; REPE CMPSB repeats byte-by-byte comparison while bytes at [ESI] and
    ; [EDI] are equal AND ECX is not yet zero.
    repe cmpsb
    je strings_equal                        ; if all bytes matched, ZF is set
    mov eax, 4
    mov ebx, 1
    mov ecx, diff_msg
    mov edx, diff_len
    int 0x80
    jmp exit_prog
strings_equal:
    mov eax, 4
    mov ebx, 1
    mov ecx, match_msg
    mov edx, match_len
    int 0x80
exit_prog:
    mov eax, 1
    mov ebx, 0
    int 0x80