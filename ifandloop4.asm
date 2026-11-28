;ifandloop4: today, we will learn about compound conditions in assembly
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

;if(x > 1 && x < 5){do something}
;cmp rax, 1
;jle exit
;cmp rax, 5
;jge exit
;----------------------------------
;if(x == 0 || x > 50){do something}
cmp rax, 0
je print ;if x = 0, jump to print
cmp rax, 50
jg print ;if x > 50, jump to print


print:
mov rax, 1 ;syscall "sys_write"
mov rdi, 1 ;fb method, 1 = stdout, 2 = stdin
mov rsi, s1 ;string location
mov rdx, slen ;string length
syscall

exit:
mov rax, 60 ;sys_exit
mov rdi, 0 ;exit code
syscall


section .data
s1: dw "hurray"
slen equ $ - s1 ;measure length of s1
