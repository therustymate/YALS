BITS 64

; RAX=0x3B  execve(
; RDI=          const char *filename,
; RSI=          const char *const *argv,
; RDX=          const char *const *envp
; syscall   );

; RAX=0x3C  exit(
; RDI=          int error_code
; syscall   );

section .text
    global _start

_start:
    xor rax, rax

    lea rdi, [rel shell]
    mov rsi, rax
    mov rdx, rax
    mov rax, 0x3B
    syscall

    mov rdi, 0x0
    mov rax, 0x3C
    syscall

shell db "/bin/sh", 0