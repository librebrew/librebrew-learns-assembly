;itoa & itob: learn how to convert integers to strings and binary in assembly
section .text
global _start

_start:



;------------------------------------------------------
;anything you add into '0' will be added onto 0x48 in the ascii table, and will
;land on a random character.

;mov rax, 5 ;5+48 = "5" in the ascii table
;mov rax, 20 ;prints D, as 20 + 48 is 0x68, which is D.
;add rax, '0' ;48 in the ascii table (must be in parenthesis.)

;mov [buf], rax ;move what's in rax into buf.
;lea rdi, [buf] ;load the starting address of buf into rdi.
;call _print ;print what's in rdi. this should now print "5" to the terminal,
;as 0x53 in the ascii table is "5"
;------------------------------------------------------



mov rdi, 5 ;initial value that gets inputted into itoa
push rdi ;save rdi to the stack
lea rsi, [buf + 32] ;so we can dynamically change the buffer location
call _itoa
mov rdi, rax 
call _print

;mov rdi, 5 ;initial value that gets inputted into itoa (0101)
pop rdi ;remove rdi from the stack
lea rsi, [buf + 32] ;so we can dynamically change the buffer location
call _itob
mov rdi, rax 
call _print

call _exit

;------------------------------------------------------



_itoa:
;divide your multidecimal value by 10, take the remainder, then print the value
;it corresponds to in the ascii table.
mov rbx, 10 ;decimal is base 10 digits
mov rax, rdi
lea rdi, [rsi] ;put 32 + the starting memory address of the address in rsi into rdi for a 32 byte offset
;so we dont run backwards into unallocated memory.

mov byte [rdi], 0 ;place a null terminator
dec rdi ;move backwards, then...
mov byte [rdi], `\n` ;place a newline
   ;^^^^ we must put this to tell the assembler to only allocate ONE byte for the null terminator,
   ;otherwise, it will throw a "error: operation size not specified".
  
  _itoa_loop:
  xor rdx, rdx ;clear out rdx
  dec rdi ;decrement the memory address in rdi to move backwards and place another digit of our multidecimal value.
  div rbx ;divide rbx with rax, aka the current number in rbx by 10
  add rdx, '0' ;add whatever is in rdx with the ascii 48
  mov [rdi], dl
  cmp rax, 0
 jne _itoa_loop
  mov rax, rdi ;else: move the value of rdi into rax for printing
  ret ;return to caller
  
  ;takes the number in RDI -> repeatedly divides it by 10 (using RAX/RDX) -> 
  ;converts each remainder to an ASCII digit by adding '0' -> 
  ;stores those digits backwards starting from the end of the buffer ->
  ;and finally returns a pointer to the first digit in RAX.
  
  
  
;------------------------------------------------------



_itob: ;binary version of itoa
;divide your multidecimal value by 10, take the remainder, then print the value
;it corresponds to in the ascii table.
mov rbx, 2 ;binary is base 2
mov rax, rdi
lea rdi, [rsi] ;put 32 + the starting memory address of the address in rsi into rdi for a 32 byte offset
;so we dont run backwards into unallocated memory.

mov byte [rdi], `\0` ;null terminator
   ;^^^^ we must put this to tell the assembler to only allocate ONE byte for the null terminator,
   ;otherwise, it will throw a "error: operation size not specified".
  
  _itob_loop:
  xor rdx, rdx ;clear out rdx
  dec rdi ;decrement the memory address in rdi to move backwards and place another digit of our multidecimal value.
  div rbx ;divide rbx with rax, aka the current number in rbx by 10
  add rdx, '0' ;add whatever is in rdx with the ascii 48
  mov [rdi], dl
  cmp rax, 0 ;if we're not done dividing...
  jne _itob_loop ;jump to _itoa_loop
  mov rax, rdi ;else: move the value of rdi into rax for printing
  ret ;return to caller
  
;takes the number in RDI -> repeatedly divides it by 2 (using RAX/RDX) -> 
;converts each remainder (0 or 1) to an ASCII digit by adding '0' -> 
;stores those bits backwards starting from the end of the buffer -> 
;and finally returns a pointer to the first bit in RAX.



;------------------------------------------------------



_print:
  push rdi
  call _strlen
  pop rsi
  mov rdx, rax
  mov rax, 1
  mov rdi, 1
  syscall
  ret
  
  
;------------------------------------------------------



_exit:
  int 3 ;# pause before exiting
  mov rax, 60
  xor rdi, rdi
  syscall
  
  
  
;------------------------------------------------------



_strlen:
  push rbp
  mov rbp, rsp
  xor rcx, rcx
 _strlen_loop:
   mov al, [rdi]
   cmp al, 0x0
   je _strlen_end
   inc rcx
   inc rdi
   jmp _strlen_loop
_strlen_end:
  mov rax, rcx
  mov rsp, rbp
  pop rbp
  ret
  
  
  
;------------------------------------------------------
section .data
buf: times 128 db 0x00
