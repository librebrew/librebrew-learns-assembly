;ifandloop2: today we will learn while loops in assembly
;and how we can utilize them to their fullest extent.
section .text
global _start

_start:
mov rax, 0

compare:
cmp rax, 3 ;compare rax to 3 using every comparable aspect, 
;such as <, >, ==, <==, and >==.

;je exit ;< jump to exit if equal to 3 (jump equal)
;jne exit ;jump to exit if not equal to 3 (jump not equal)
;jl exit ; jump to exit if less than to 3 (jump less)
;jle exit ;jump to exit if less than or equal to (jump less equal)
jge exit ;jump to exit if greater than or equal to (jump greater equal)

;if greater than or equal to, jump to exit. if not, 
;fall through to the next lines and execute.

;cmp rax, 3 (compare rax to 3)
; /                   \
;if less than        if more than or equal to 
;v                      v
;rax++              jump to exit (jne exit)

jmp:
inc rax
jmp compare ;jump back to compare for the while loop

;ofcourse, after the third run, rax meets the condition (rax >== 3),
;so the program jumps to exit as instructed.

exit:
mov rax, 60 ;sys_exit
mov rdi, 0 ;exit code
syscall


section .data
s1: dw "rax is 3"
slen equ $ - s1 ;measure length of s1

;while(rax < 3){rax++;}
