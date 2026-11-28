;ifandloop3: today we will learn while and for loops in assembly
;and how we can utilize them to their fullest extent.

;SIGNED COMPARISONS
;jg <function> ;jump to <function> if greater than
;jge <function> ;jump to <function> if greater than or equal to
;jl <function>  ;jump to <function> if less than to 
;jle <function> ;jump to <function> if less than or equal to 

;UNSIGNED COMPARISONS
;jb <function> ;jump to <function> if below 3
;ja <function> ;jump to <function> if above 3
;jae <function> ;jump to <function> if above or equal
;jbe <function> ;jump to <function> if below or equal 

;MISC COMPARISONS
;je <function> ;jump to <function> if equal
;jz <function> ;jump to <function> if zero
;jnz <function> ;jump to <function> if not zero

section .text
global _start

_start:
mov rax, 0

compare:
cmp rax, 255 
jge exit 

jmp:
inc rax
jmp compare ;jump back to compare for the while loop


exit:
;int3 ;interrupt: fulfill the conditions above, and stop when it reaches this line.
;requires manual intervention to reach the code below.
mov rax, 60 ;sys_exit
mov rdi, 0 ;exit code
syscall


section .data
s1: dw "rax is 3"
slen equ $ - s1 ;measure length of s1

;while(rax < 3){rax++;}
;also functions as
;for(i = 0; i < 3; i++)
