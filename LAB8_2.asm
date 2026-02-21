.data
fout: .asciz "DNA.txt"
input: .asciz "enter the input file name"
output: .asciz "enter the output file name"

store: .asciz ""

inbuff: .asciz ""
outbuff: .asciz ""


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

printstr(input)
readstr(inbuff)
printstr(output)
readstr(outbuff)

la t0, inbuff

loop1:
    lb t1, 0(t0)      

    beqz t1, done1    
    li t2, '\n'       
    beq t1, t2, replace1  
    addi t0, t0, 1    
    j loop1

replace1:
    sb zero, 0(t0)    

done1:

la t0, outbuff

loop:
    lb t1, 0(t0)      

    beqz t1, done  
    li t2, '\n'       
    beq t1, t2, replace
    addi t0, t0, 1    
    j loop

replace:
    sb zero, 0(t0)    

done:



# open file
li a7 1024
la a0, inbuff
li a1, 0
ecall

# read from file
# -- a0 already has the descriptor from the open operatoin --
mv t0, a0 # save the file's descriptor
li a7, 63
la a1, store
li a2, 20
ecall

# close the file
li a7, 57
mv a0, t0
ecall


# open file
li a7 1024
la a0, outbuff
li a1, 0
ecall

# write to file
# -- a0 already has the descriptor from the open operatoin --
mv t0, a0 # save the file's descriptor
li a7, 64
la a1, store
li a2, 20
ecall

# close the file
li a7, 57
mv a0, t0
ecall


