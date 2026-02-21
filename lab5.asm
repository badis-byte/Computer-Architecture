

.global _start
.data
msg: .asciz "Salem"
.text
_start:

li a7, 4
la a0, msg
ecall

li a7, 10
ecall