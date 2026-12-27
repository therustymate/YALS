BITS 32

; EAX=0xB   execve(
; EBX=          const char *filename,
; ECX=          const compat_uptr_t *argv,
; EDX=          const compat_uptr_t *envp
; int 0x80  );

; EAX=0x1   exit(
; EBX=          int error_code
; int 0x80  );

section .text
    global _start

_start:
    jmp short execute_prepare

execute:
    xor eax, eax

    pop ebx
    mov ecx, eax
    mov edx, eax
    mov eax, 0xB
    int 0x80

    mov ebx, 0x0
    mov eax, 0x1
    int 0x80

execute_prepare:
    call execute

cmd db "/bin/sh", 0