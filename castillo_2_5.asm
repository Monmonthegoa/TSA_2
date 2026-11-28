; ============================================================================
; Student Name : Mon Kendrick C. Castillo
; Date         : November 28, 2026
; Activity     : Activity 2.5 - Integrated Mini-Program
; ============================================================================

; --------------------------- Symbolic Constants ---------------------------
CHAR_BUF_SIZE EQU 2                         ; EQU constant: buffer size (1 char + '\n')
%define RESULT_MSG "Inspected character: "    ; %define constant: output prefix
%define RESULT_LEN 21                       ; %define constant: byte length of RESULT_MSG

; ----------------------------- Initialized Data -----------------------------
section .data
    prompt_msg  DB "Enter a single character: "
    prompt_len  EQU $ - prompt_msg
    newline_ch  DB 10

; ---------------------------- Uninitialized Data ----------------------------
section .bss
    in_char     RESB CHAR_BUF_SIZE          ; Buffer sized by CHAR_BUF_SIZE constant
    out_char    RESB 1                      ; Inspected character copy

; ------------------------------- Program Code -------------------------------
section .text
    global _start

_start:
    ; 1. First sys_write: display prompt
    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, prompt_msg                     ; prompt address
    mov edx, prompt_len                     ; prompt byte length
    int 0x80

    ; 2. sys_read: read single character into buffer using CHAR_BUF_SIZE
    mov eax, 3                              ; sys_read
    mov ebx, 0                              ; stdin
    mov ecx, in_char                        ; destination buffer
    mov edx, CHAR_BUF_SIZE                  ; byte count from EQU constant
    int 0x80

    ; 3. Indirect addressing: inspect first byte read via [EBX]
    mov ebx, in_char                        ; load buffer address into EBX
    mov al, [ebx]                           ; indirect memory read of first character
    mov [out_char], al                      ; store inspected character

    ; 4. Second sys_write: display prefix using %define constants
    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, RESULT_MSG                     ; %define string macro
    mov edx, RESULT_LEN                     ; %define length macro
    int 0x80

    ; 5. Third sys_write: display the inspected character + newline
    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, out_char                       ; inspected character address
    mov edx, 1                              ; 1 byte
    int 0x80

    mov eax, 4                              ; sys_write
    mov ebx, 1                              ; stdout
    mov ecx, newline_ch                     ; newline address
    mov edx, 1                              ; 1 byte
    int 0x80

    ; 6. Clean termination via sys_exit
    mov eax, 1                              ; sys_exit
    mov ebx, 0                              ; status 0
    int 0x80