

.data
A: .word 0:10
enter: .asciz "enter the 10 numbers:"
result: .asciz "the sum of the array is "
endl: .asciz "\n"

.text

.macro printstr( %address )
	li a7, 4
	la a0, %address
	ecall
.end_macro

.macro printint( %number)
	li a7, 1
	mv a0, %number
	ecall
.end_macro

.macro readint()
	li a7, 5
	ecall
.end_macro
	
printstr(enter)
printstr(endl)

li a2, 10
li a1, 0
la a3, A
li a6, 0
for:
beq a1, a2, end

readint()
add a6, a6, a0

sw a0, 0(a3)

addi a3, a3, 4
addi a1, a1, 1

jal x0, for

end:
printstr(result)
printint(a6)















