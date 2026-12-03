; Andrii Opimakh, KI-251, no. 21. Linux x86-64.
section .data
    message db "KI-251 Opimakh",10
    length equ $-message
section .text
    global _start
_start:
    mov eax,1            ; write sends the message to standard output.
    mov edi,1
    mov rsi,message
    mov edx,length       ; The length follows the actual string size.
    syscall
    mov eax,60           ; exit ends the process successfully.
    xor edi,edi
    syscall
section .note.GNU-stack noalloc noexec nowrite progbits
