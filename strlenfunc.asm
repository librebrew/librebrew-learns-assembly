;string length function: make a function that finds the length
;of a string given to it by its parameters

;https://www.youtube.com/watch?v=6igA8Hrofb4&list=PL9o2C-4xGfjHl5PF-Xt-yWH2zc4wjJ3AW&index=9

section .text
global _start

_start:

;change this |vvvv|
lea rdi, [s1] ;consider this the input for our loop below; we put whatever string we want to measure here, instead of the loop for easy inputting
call _strlen ;save _strlen onto the stack

int3 ;add interrupt here to not clobber rax on exit
mov rax, 60
mov rdi, 0
syscall


_strlen:
mov rax, rdi ;initial setup: take value from rdi and pass it on

loop:
  mov bl, [rax] ;load the value of 0x402000 into bl, aka rbx's 1 byte lower register
  cmp bl, 0 ;compare bl to 0, aka the null terminator
  je _strlen_exit ;if equal, jump to exit
  inc rcx ;increment rcx to keep track of how many bytes we've gone through
  inc rax ;increment rax to progress forward in memory
  jmp loop
;if(char = \0){exit;}
;else{rcx++ rax++}

_strlen_exit:
mov rax, rcx ;move the amount of times the program looped into rax for final value
;int3 ;add a breakpoint for manual intervention once the condition is complete
ret ;remove _strlen from the stack, like malloc and free

section .data
s1: dw "First!", 0 ;the null terminator (, 0) adds a 00 00 after the string is finished
s2: dw "Second!", 0
s3: dw "Third!", 0
