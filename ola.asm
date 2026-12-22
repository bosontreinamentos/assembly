; Curso de Assembly x86-64
; Bóson Treinamentos
; Programa: ola.asm
; Objetivos: Testar a instalação e exibir uma mensagem no terminal

section .data
    mensagem:   db  "Olá, Pessoal!", 10
    tamanho     equ $ - mensagem 
section .text
global _start

_start:
    ; Exibir mensagem no terminal
    mov     rax, 1 
    mov     rdi, 1  
    lea     rsi, [rel mensagem] 
    mov     rdx, tamanho  s
    syscall

    ; Encerrar o programa
    mov     rax, 60  
    xor     rdi, rdi 
    syscall
