;arithmetic: learn how to use arithmetic in assembly
;arithmetic instructions usually only have one operand, which requires a value
;to be assigned into rax, no matter the type of arithmetic instruction

;mul is only for positive numbers; 
;imul can multiply using two operands/values, as well as both positive and negative numbers.

;with division, if you divide unevenly (say rax = 6 / rbx = 4), 
;you would get 0x01 as the quotient in rax, and 0x02 in rdx as the remainder. 
;idiv is the same as imul, with one difference: you must use cqo to put the massive value of
;a negative number into the corrosponding register, aka rdx. 
section .text
global _start

_start:

mov rax, 3
mov rdx, 4
mov rbx, 2

;multiplication
mul rdx ;multiplies rdx with rax by default.
imul rbx, rdx ;multiplies rbx with rdx and puts it into rbx.
imul rbx, 5
imul rbx, 0x7

;division
mov rdx, 0 ;rdx must be cleared as it stores part of the value we're dividing anyways.
mov rax, 0
mov rbx, 0

mov rax, 25 
mov rbx, 7
div rbx ;divide rbx with rax; 0x03 as a quotient in rax, and 0x04 as a remainder in rdx.

mov rax, 0
mov rbx, 0
mov rdx, 0
mov rax, -7
cqo ;merge rax and rdx to support the value
mov rsi, 4
idiv rsi ;the quotient is -1 (0xffffffffffffffff in rax), and the remainder is -3 (0xfffffffffffffffd in rdx)

section .data
