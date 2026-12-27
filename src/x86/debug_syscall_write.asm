BITS 32

; EAX=0x4   write(
; EBX=          unsigned int fd,
; ECX=          const char *buf,
; EDX=          compat_size_t count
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

    mov ebx, 0x1
    pop ecx
    mov edx, debug_len
    mov eax, 0x4
    int 0x80

    mov ebx, 0x0
    mov eax, 0x1
    int 0x80

execute_prepare:
    call execute
    
debug       db "x86 Yet Another Linux Shellcode", 0x0A
debug_len   equ $ - debug