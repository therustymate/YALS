BITS 32

; EAX=0xB   execve(
; EBX=          const char *filename,
; ECX=          const char *const *argv,
; EDX=          const char *const *envp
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

    pop ebx                 ; const char *filename      <= argv1 (JMP-CALL-POP)
    mov ecx, eax            ; const char *const *argv   <= NULL
    mov edx, eax            ; const char *const *envp   <= NULL
    mov eax, 0xB            ; execve()
    int 0x80

    mov ebx, 0x0            ; int error_code            <= 0x0
    mov eax, 0x1            ; exit()
    int 0x80

execute_prepare:
    call execute
    db "/bin/sh", 0         ; argv1