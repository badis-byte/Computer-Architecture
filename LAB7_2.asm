


.data
msg: .asciz "enter the size of the matrix: "
space: .asciz " "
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


.macro accesst0(%i ,%j)
mul t1, %i, a4
add t1, t1, %j
slli t1, t1, 2
add t1, t1, a3
lw, t0, 0(t1)
.end_macro

.macro modify(%i, %j, %v)
mul t1, %i, a4
add t1, t1, %j
slli t1, t1, 2
add t1, t1, a3
sw %v, 0(t1)
.end_macro


printstr(msg)
readint()
mv a4, a0 # n
slli a0, a0, 2
li a7, 9
ecall

 li a1, 0 # i
 li a2, 0 # j
 mv a3, a0 # a3 array Base

 for1:
 beq a1, a4, end1
  
 for2:
 beq a2, a4, end2
 add a6, a1, a2 # i+j
 modify(a1, a2, a6)
 accesst0(a1, a2)
 mv a5, t0 # a[i][j]
 
 blez a1, neg1 # if i<=0
 addi a6, a1, -1
 accesst0(a6, a2)
 mv a6, t0 # a[i-1][j]
 add a7, a5, a6 # a[i][j] + a[i-1][j]
 modify(a1, a2, a7)
 neg1:
 blez a2, neg2 # if j<=0
 addi a6, a2, -1
 accesst0(a1, a6)
 mv a6, t0 # a[i][j-1]
 add a7, a5, a6 # a[i][j] + a[i][j-1]
 modify(a1, a2, a7)
 neg2:
 printint(t0)
 printstr(space)
 addi a2, a2, 1
 beq a2, a2, for2
 end2:
 li a2, 0
 printstr(endl)
 addi a1, a1, 1
 beq a1, a1, for1
 end1:
 
 



















