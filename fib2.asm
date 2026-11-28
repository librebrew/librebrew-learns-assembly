;fibbanoci sequence using while/for loop.

section .text
global _start

_start:
mov rax, 100

compare:
cmp rax, 0
jl exit 

jmp:
inc rbx
add rbx, rax
mov rcx, rbx
add rcx, rax
add rax, rbx
add rbx, rax
add rax, rbx
jmp compare ;jump back to compare for the while loop

exit:
mov rax, 60 ;sys_exit
mov rdi, 0 ;exit code
syscall

section .data
s1: dw "rax is 3"
slen equ $ - s1 ;measure length of s1

;while(rax < 100){do fibbanoci;}
;also functions as
;for(i = 0; i < 100; i++)
;i'm very proud of myself because i took knowledge i learnt recently, and combined it with something i learnt in the past.
;this shows my growth overall in the learning of assembly
