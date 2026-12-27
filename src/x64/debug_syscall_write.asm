BITS 64

; RAX=0x1   write(
; RDI=          unsigned int fd,
; RSI=          const char *buf,
; RDX=          size_t count
; syscall   );

; RAX=0x3C  exit(
; RDI=          int error_code
; syscall   );

section .text
    global _start

_start:
    xor rax, rax

    mov rdi, 0x1            ; unsigned int fd   <= stdout
    lea rsi, [rel argv2]    ; const char *buf   <= argv2
    mov rdx, argv3          ; size_t count      <= argv3
    mov rax, 0x1            ; write()
    syscall

    mov rdi, 0x0            ; int error_code    <= 0x0
    mov rax, 0x3C           ; exit()
    syscall

argv2       db "x64 Yet Another Linux Shellcode", 0x0A, 0
argv3       equ $ - argv2 - 1