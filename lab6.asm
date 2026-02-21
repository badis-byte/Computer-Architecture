.data
choice: .asciz "1.Temp | 2.Binary"
binary: .asciz "1.To Binary | 2.To Decimal"
temp: .asciz "1.To Celcius | 2.To fehrenheit"
ok: .asciz "Here is your result"
.text

.macro inputint(%arg)
mv t1, a0
li a7, 51
la a0, %arg
ecall
mv a0, t1
.end_macro

.macro msg(%arg)
mv t1, a0
li a7, 55
li a1, 1
la a0, %arg
ecall
mv a0, t1
.end_macro

inputint(choice)
li t1, 2
beq a0, t1, Binary
inputint(choice)









beq x0, x0, almost
Binary:








beq x0, x0, almost





























