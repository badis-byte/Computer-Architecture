


.global main
.data 
msg: .asciz "salem\n"
hi: .asciz "please enter a number:\n"

.text 
main:
li a7, 4
la a0, hi
ecall

li a7, 5
ecall
mv t0, a0
#t0 is n

li t1, 1
#t1 is the iterator

blt t0, t1, end
loop:

addi t1, t1, 1

li a7, 4
la a0, msg
ecall

bge t0, t1, loop

end:

li a7, 10
ecall





