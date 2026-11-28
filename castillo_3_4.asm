; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 3.4 - AND/OR/XOR/NOT - Bit Manipulation Techniques
section .data
    done_msg DB "Bitwise ops complete: AND masked high nibble, OR set low nibble, XOR zeroed/toggled, NOT inverted bits (0101b).", 10
    done_len EQU $ - done_msg
section .text
    global _start
_start:
    ; Load 0011 1010b (3Ah) into AL and mask high nibble with 0Fh to clear upper 4 bits
    mov al, 00111010b
    and al, 0Fh                 ; masking clears upper nibble, keeping lower nibble (0Ah)
    ; Force low-order nibble bits to 1 using OR with 0Fh
    or al, 0Fh                  ; setting bits forces low nibble to 1111b (0Fh)
    ; Toggle bits using XOR with a mask, then clear EAX via XOR EAX, EAX;
    ; XOR EAX, EAX is often preferred over MOV EAX, 0 because it needs no
    ; immediate operand encoding and avoids register-write stalls on many CPUs.
    xor al, 00000101b           ; toggles bits 0 and 2 of AL
    xor eax, eax                ; zeros EAX cleanly
    ; NOT performs bitwise one's complement (flips every bit), not two's
    ; complement arithmetic negation (which also adds 1).
    mov al, 1010b               ; 0000 1010b
    not al                      ; inverts all 8 bits to 1111 0101b (low nibble 0101b)
    ; Display confirmation message via sys_write
    mov eax, 4
    mov ebx, 1
    mov ecx, done_msg
    mov edx, done_len
    int 0x80
    ; Clean exit
    mov eax, 1
    mov ebx, 0
    int 0x80