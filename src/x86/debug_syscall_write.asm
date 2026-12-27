BITS 32

; EAX=0x4   write(
; EBX=          unsigned int fd,
; ECX=          const char *buf,
; EDX=          size_t count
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

    mov ebx, 0x1            ; unsigned int fd       <= stdout
    pop ecx                 ; const char *buf       <= argv2 (JMP-CALL-POP)
    mov edx, argv3          ; size_t count          <= argv3
    mov eax, 0x4            ; write()
    int 0x80

    mov ebx, 0x0            ; int error_code        <= 0x0
    mov eax, 0x1            ; exit()
    int 0x80

execute_prepare:
    call execute
    
argv2       db "x86 Yet Another Linux Shellcode", 0x0A
argv3       equ $ - argv2