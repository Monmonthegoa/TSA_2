; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 4.2 - CMP and Unsigned Conditional Jumps
ARR_LEN EQU 5                               ; Array length constant
section .data
    data_arr    DB 10, 20, 30, 40, 50       ; 5 byte elements
    done_msg    DB "All array elements checked within unsigned bounds [0..ARR_LEN).", 10
    done_len    EQU $ - done_msg
section .text
    global _start
_start:
    xor esi, esi                            ; Unsigned index starting at 0
bounds_loop:
    ; Compare unsigned index ESI against ARR_LEN; JB/JAE are used because
    ; array indices and lengths are non-negative unsigned counts, whereas
    ; JL/JGE interpret bit 31 as a sign bit.
    cmp esi, ARR_LEN
    jae bounds_done                         ; exit once ESI >= ARR_LEN (unsigned)
    mov al, [data_arr + esi]                ; access current element safely
    inc esi                                 ; advance index to next element
    jmp bounds_loop
bounds_done:
    mov eax, 4
    mov ebx, 1
    mov ecx, done_msg
    mov edx, done_len
    int 0x80
    mov eax, 1
    mov ebx, 0
    int 0x80