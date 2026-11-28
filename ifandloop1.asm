;ifandloop1: today we will learn if statements and loops in assembly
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
mov rax, 3

;if(rax == 3){prinf("rax is 3");}
;if the condition is met, we fall to the next command.
;what matters if it isnt met, and if it isnt, we skip to exit.


cmp rax, 3 ;compare rax to 3 using every comparable aspect, 
;such as <, >, ==, <==, and >==.

jne exit 

;logically, if rax is equal to three, it falls through and 
;moves onto "print". if it isnt equal, it jumps to "exit" and
;terminates the program with error code (0)

;cmp rax, 3 (compare rax to 3)
; /               \
;if equal         if not equal 
;v                      v
;fall to print        jump to exit (jne exit)

;you COULD make it so that if it is equal or not equal to x,
;it jumps to different functions depending on your usecase.
;such as, if it isnt equal to 3, print "not equal to 3",
;and vise versa.

print:
mov rax, 1 ;syscall "sys_write"
mov rdi, 1 ;fb method, 1 = stdout, 2 = stdin
mov rsi, s1 ;string location
mov rdx, slen ;string length
syscall
;endif and continue executing the rest of the lines

exit:
mov rax, 60 ;sys_exit
mov rdi, 0 ;exit code
syscall

;loop:
;inc rax
;jmp loop ;recursion, will run forever.

section .data
s1: dw "rax is 3"
slen equ $ - s1 ;measure length of s1

