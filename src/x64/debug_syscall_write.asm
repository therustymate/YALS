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

    mov rdi, 0x1
    lea rsi, [rel debug]
    mov rdx, debug_len
    mov rax, 0x1
    syscall

    mov rdi, 0x0
    mov rax, 0x3C
    syscall

debug       db "x64 Yet Another Linux Shellcode", 0x0A, 0
debug_len   equ $ - debug - 1