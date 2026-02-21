.data
fout: .asciz "DNA.txt"
buffer: .asciz "The quick brown fox jumps over the lazy dog."
inbuffer: .asciz ""
num: .asciz "haracters of our string"
numc: .asciz "number of c's"
numg: .asciz "number of g's"

.text

.macro printstr( %address )
	li a7, 4
	la a0, %address
	ecall
.end_macro

.macro readstr( %address )
	li a7, 8
	li a1, 50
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



# open file
li a7 1024
la a0, fout
li a1, 0
ecall

# read from file
# -- a0 already has the descriptor from the open operatoin --
mv t0, a0 # save the file's descriptor
li a7, 63
la a1, inbuffer
li a2, 20
ecall

li t1, 0
li t2, 0
li t3, 'C'
li t4, 'G'
# a1 has the address of the buffer

Loop:
lb t5, 0(a1)
beqz t5 END # in case were done

bne t5, t3, notc
addi t1, t1, 1
notc:
beqz t5 END # in case were done

bne t5, t4, notg
addi t2, t2, 1
notg:

addi a1, a1, 1
jal zero Loop
END:


# a0 n char
mv t5, a0
# t1 n c
# t2 n g

# dialog for num
li a7, 56
la a0, num
mv a1 t5
ecall

# dialog for numc
li a7, 56
la a0, numc
mv a1 t1
ecall

# dialog for numg
li a7, 56
la a0, numg
mv a1 t2
ecall




