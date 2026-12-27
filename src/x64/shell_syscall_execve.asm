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
    
    lea rdi, [rel argv1]    ; const char *filename      <= argv1
    mov rsi, rax            ; const char *const *argv   <= NULL
    mov rdx, rax            ; const char *const *envp   <= NULL
    mov rax, 0x3B           ; execve()
    syscall

    mov rdi, 0x0            ; int error_code            <= 0x0
    mov rax, 0x3C           ; exit()
    syscall

argv1 db "/bin/sh", 0