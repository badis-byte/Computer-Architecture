


.global main

.data
eq: .asciz "the two numbers are EQUAL"
neq: .asciz "the two numbers are NOT equal"
ask1: .asciz "enter a number: "
ask2: .asciz "enter a second one: "

.text
main:

#asking for a

li a7, 4
la a0, ask1
ecall

#reading a in t1

li a7, 5
ecall
mv t1, a0


#asking for b

li a7, 4
la a0, ask2
ecall

#reading b in t2

li a7, 5
ecall
mv t2, a0

beq t1, t2, EQUAL

li a7, 4
la a0, neq
ecall

beq zero, zero, END
EQUAL:
li a7, 4
la a0, eq
ecall

END:
li a7, 10
ecall



