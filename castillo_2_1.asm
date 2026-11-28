; ============================================================================
; Student Name : Mon Kendrick C. Castillo
; Date         : November 28, 2026
; Activity     : Activity 2.1 - Reading and Echoing User Input
; ============================================================================

BUF_SIZE EQU 32                 ; Symbolic constant for input buffer capacity

section .data
    prompt      DB "Enter your name: "
    prompt_len  EQU $ - prompt  ; Exact byte length of prompt message

    echo_msg    DB "You entered: "
    echo_len    EQU $ - echo_msg

section .bss
    user_buf    RESB BUF_SIZE   ; Reserve 32 bytes in .bss for user input
    bytes_read  RESB 4          ; Store return value (byte count) from sys_read

section .text
    global _start

_start:
    ; Display prompt using sys_write (EAX=4, EBX=1 [stdout], ECX=buf, EDX=len)
    mov eax, 4                  ; sys_write
    mov ebx, 1                  ; standard output
    mov ecx, prompt             ; address of prompt string
    mov edx, prompt_len         ; number of bytes to write
    int 0x80                    ; invoke kernel

    ; Read user input using sys_read (EAX=3, EBX=0 [stdin], ECX=buf, EDX=len)
    mov eax, 3                  ; sys_read
    mov ebx, 0                  ; standard input
    mov ecx, user_buf           ; destination buffer address
    mov edx, BUF_SIZE           ; max bytes to read
    int 0x80                    ; returns actual bytes read in EAX
    mov [bytes_read], eax       ; save byte count before EAX is overwritten

    ; Display confirmation prefix ("You entered: ")
    mov eax, 4                  ; sys_write
    mov ebx, 1                  ; standard output
    mov ecx, echo_msg           ; address of confirmation message
    mov edx, echo_len           ; length of confirmation message
    int 0x80

    ; Echo back the exact number of bytes read from user_buf
    mov eax, 4                  ; sys_write
    mov ebx, 1                  ; standard output
    mov ecx, user_buf           ; buffer containing user input
    mov edx, [bytes_read]       ; byte count returned by sys_read
    int 0x80

    ; Clean exit using sys_exit (EAX=1, EBX=0)
    mov eax, 1                  ; sys_exit
    mov ebx, 0                  ; exit code 0 (success)
    int 0x80