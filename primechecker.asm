section .data
    prime db "that number is a prime!", 10
    lengthp equ $ - prime

    not_prime db "that number is not a prime!", 10
    lengthnp equ $ - not_prime

    

section .text
    global _start



_start:
    mov r13, 69420 ;the input number
    cmp r13, 2
    jl print_false


    mov r14, 2
    mov rax, r13
    jmp isprime_loop



isprime_loop:
    cmp r14, rax
    je print_true


    xor rdx, rdx
    div r14
    mov rax, r13


    cmp rdx, 0
    je print_false


    inc r14
    jmp isprime_loop



print_true:
    mov rax, 1
    mov rdi, 1
    mov rsi, prime
    mov rdx, lengthp
    syscall
    jmp exit_program



print_false:
    mov rax, 1
    mov rdi, 1
    mov rsi, not_prime
    mov rdx, lengthnp
    syscall
    jmp exit_program



exit_program:
    mov rax, 60
    xor rdi, rdi
    syscall
