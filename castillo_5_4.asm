; Student Name : Mon Kendrick C. Castillo
; Date         : November 29, 2026
; Activity     : Activity 5.4 - File-Handling System Calls
section .data
    filename    DB "ta5_sample.txt", 0
    file_text   DB "Hello from NASM sys_creat and sys_write!", 10
    text_len    EQU $ - file_text
section .bss
    fd_store    RESB 4                      ; Saved file descriptor
    read_buf    RESB 64                     ; Buffer for reading file back
section .text
    global _start
_start:
    ; 1. sys_creat (EAX=8): create file with mode 0644o
    mov eax, 8
    mov ebx, filename
    mov ecx, 0644o
    int 0x80
    mov [fd_store], eax                     ; save returned file descriptor
    ; 2. sys_write (EAX=4): write message into created file
    mov eax, 4
    mov ebx, [fd_store]
    mov ecx, file_text
    mov edx, text_len
    int 0x80
    ; 3. sys_close (EAX=6): close file after writing
    mov eax, 6
    mov ebx, [fd_store]
    int 0x80
    ; 4. sys_open (EAX=5): reopen file read-only (O_RDONLY = 0)
    mov eax, 5
    mov ebx, filename
    mov ecx, 0
    int 0x80
    mov [fd_store], eax                     ; save new read file descriptor
    ; 5. sys_read (EAX=3): read bytes into read_buf
    mov eax, 3
    mov ebx, [fd_store]
    mov ecx, read_buf
    mov edx, 64
    int 0x80
    ; 6. sys_write (EAX=4): print read contents to stdout (FD=1)
    mov edx, eax                            ; actual byte count returned by sys_read
    mov eax, 4
    mov ebx, 1
    mov ecx, read_buf
    int 0x80
    ; 7. sys_close (EAX=6): close file descriptor and exit
    mov eax, 6
    mov ebx, [fd_store]
    int 0x80
    mov eax, 1
    mov ebx, 0
    int 0x80