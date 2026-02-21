



.global main
.data
msg: .asciz "salem "
name: .asciz "enter your name: "

.text 
main:

li a7, 4
la a0, name
ecall

li a7, 8
li a1, 10
ecall

mv t0, a0

li a7, 4
la a0, msg
ecall

mv a0, t0
ecall

li a7, 10
ecall
