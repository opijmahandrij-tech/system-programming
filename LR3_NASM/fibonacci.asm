; Andrii Opimakh, KI-251, no. 21. Linux x86-64, System V ABI.
default rel
global main
global fibonacci
extern printf, scanf, puts
section .rodata
    prompt db "Enter the Fibonacci number (0-93): ",0
    fmtin db "%d",0
    fmtout db "F(%d) = %llu",10,0
    invalid db "Please enter an integer between 0 and 93.",0
section .bss
    cache resq 94                 ; Stored results avoid repeated recursion.
    ready resb 94                 ; A separate flag distinguishes F(0)=0.
section .text
main:
    push rbp
    mov rbp,rsp
    sub rsp,16                    ; Keep RSP aligned at every function call.
    lea rdi,[prompt]
    xor eax,eax                   ; No vector arguments for variadic printf.
    call printf wrt ..plt
    lea rdi,[fmtin]
    lea rsi,[rbp-4]                ; scanf receives the address of local n.
    xor eax,eax
    call scanf wrt ..plt
    cmp eax,1                     ; Reject conversion failure and EOF.
    jne .bad
    mov edi,[rbp-4]
    cmp edi,93
    ja .bad                       ; Unsigned comparison rejects negative n.
    call fibonacci
    mov rdx,rax                   ; Third printf argument is F(n).
    mov esi,[rbp-4]                ; Second printf argument is n.
    lea rdi,[fmtout]
    xor eax,eax
    call printf wrt ..plt
    xor eax,eax
    leave
    ret
.bad:
    lea rdi,[invalid]
    call puts wrt ..plt
    mov eax,1
    leave
    ret
fibonacci:
    push rbp
    mov rbp,rsp
    sub rsp,32                    ; Local n and the first recursive result.
    mov [rbp-4],edi                ; Preserve n across both recursive calls.
    cmp edi,2
    jb .base
    lea rax,[ready]
    cmp byte [rax+rdi],0
    jne .cached
    dec edi
    call fibonacci                ; First branch computes F(n-1).
    mov [rbp-16],rax               ; RAX is caller-saved; preserve the result.
    mov edi,[rbp-4]
    sub edi,2
    call fibonacci                ; Second branch computes F(n-2).
    add rax,[rbp-16]               ; Combine both branches.
    mov edi,[rbp-4]
    lea rdx,[cache]
    mov [rdx+rdi*8],rax            ; Each result occupies eight bytes.
    lea rdx,[ready]
    mov byte [rdx+rdi],1
    leave
    ret
.cached:
    lea rax,[cache]
    mov rax,[rax+rdi*8]
    leave
    ret
.base:
    mov eax,edi                    ; F(0)=0 and F(1)=1.
    leave                         ; Restore this recursive stack frame.
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
