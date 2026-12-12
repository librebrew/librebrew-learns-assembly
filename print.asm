;print: make a function that prints a given string within its parameters

;_start loads "s1" into rdi and calls print -> print takes rdi and calls _strlen -> 
;_strlen takes the address from rdi, loops for how many characters are in rdi, and returns the amount of loops as an answer -> 
;the answer gets put into print for rdi (strlen parameter) and prints string -> 
;returns to _start, and exit sits below _start, so the program exits successfully
section .text
global _start

_start:
lea rdi, [s2] ;printf(s2);
call _print

lea rdi, [s1] ;printf(s1);
call _print

exit:
mov rax, 60 ;sys_exit
;mov rdi, 0 ;return 0 for success
xor rdi, rdi ;runs faster
syscall

_print:
;lea rdi, [s1] ;load into rdi the address of s1
;assume rdi has been set externally and continue on

push rdi ;pushing rdi to the stack means that if rdi gets clobbered, there's a copy of rdi on the stack, able to be accessed
call _strlen ;call _strlen to find out string length
pop rdi ;remove rdi from the stack as it is no longer needed

mov rdx, rax ;the string length is put into rax from _strlen_exit, so we put that value into rdx to tell the system the string length.
mov rsi, rdi ;rdi contains the address of the string anyways so load it into rsi
mov rax, 1 ;sys_write
mov rdi, 1 ;stdout
;lea rsi, [s1] ;load the address of s1 into rsi
syscall
ret ;return to caller


;strlen function
_strlen:
mov rax, rdi ;initial setup: take value from rdi and pass it on
xor rcx, rcx ;if s2 is printed before s1, it will print s1 again due to a bug. this is here to prevent that

loop:
  mov bl, [rax] ;load the value of 0x402000 into bl, aka rbx's 1 byte lower register
  cmp bl, 0 ;compare bl to 0, aka the null terminator
  je _strlen_exit ;if equal, jump to exit
  inc rcx ;increment rcx to keep track of how many bytes we've gone through
  inc rax ;increment rax to progress forward in memory
  jmp loop
_strlen_exit:
mov rax, rcx ;move the amount of times the program looped into rax for the final string length
ret ;return to caller
;strlen function end 

section .data
s1: db "String 1", 10, 0 ;10 is \n, 0 is null terminator. without it, it would print twice
s2: db "String 2", 10, 0 ;10 is \n, 0 is null terminator. without it, it would print twice.
