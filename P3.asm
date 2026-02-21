#  s = (a + b) – (c + 101)



.global main

.data
a: .asciz "enter the first number (a): "
b: .asciz "enter the second number (b): "
c: .asciz "enter the third number (c): "
msg: .asciz "the result of our equation is: "

.text 
main:
#asking for a
li a7, 4
la a0, a
ecall

#reading a in t1
li a7, 5
ecall
mv t1, a0


# asking for b
li a7, 4
la a0, b
ecall

#reading b in t2
li a7, 5
ecall
mv t2, a0

#asking for c
li a7, 4
la a0, c
ecall

#reading c in t3
li a7, 5
ecall
mv t3, a0

#simple math logic
add t4, t1, t2
addi t5, t3, 101

sub t6, t4, t5

#messadge showing
li a7, 4
la a0, msg
ecall

li a7, 1
mv a0, t6
ecall






