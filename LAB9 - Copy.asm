.data
newline:    .asciz  "\n"
result_msg: .asciz  "Result = "
.text
.globl main

# power(a0=x, a1=n)
# Returns x^n in a0
power:
    addi sp, sp, -16
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    
    mv s0, a0         # s0 = x
    mv s1, a1         # s1 = n
    li s2, 1          # s2 = result = 1
    
power_loop:
    beqz s1, power_end
    mul s2, s2, s0    # result *= x
    addi s1, s1, -1   # n--
    j power_loop
    
power_end:
    mv a0, s2         # a0 = result
    
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    addi sp, sp, 16
    ret

# times(a0=x, a1=n)
# Returns n*x in a0
times:
    mul a0, a0, a1    # a0 = x * n
    ret               # No need to save/restore ra since this is a leaf function

# exp(a0=x)
exp:
    addi sp, sp, -24
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    
    mv s0, a0         # s0 = x (save input)
    
    # Calculate x^5
    mv a0, s0         # a0 = x
    li a1, 5          # a1 = 5
    jal ra, power
    mv s1, a0         # s1 = x^5
    
    # Calculate x^3
    mv a0, s0         # a0 = x
    li a1, 3          # a1 = 3
    jal ra, power
    mv s2, a0         # s2 = x^3
    
    # Calculate 6*x^3
    mv a0, s2         # a0 = x^3
    li a1, 6          # a1 = 6
    jal ra, times
    mv s3, a0         # s3 = 6*x^3
    
    # Calculate 3*x
    mv a0, s0         # a0 = x
    li a1, 3          # a1 = 3
    jal ra, times
    mv s4, a0         # s4 = 3*x
    
    # Calculate final result
    add a0, s1, s3    # a0 = x^5 + 6*x^3
    add a0, a0, s4    # a0 = x^5 + 6*x^3 + 3*x
    addi a0, a0, 4    # a0 = x^5 + 6*x^3 + 3*x + 4
    
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    addi sp, sp, 24
    ret

main:
    addi sp, sp, -8   # Allocate stack space
    sw ra, 0(sp)      # Save return address
    sw s0, 4(sp)      # Save s0
    
    li a7, 5          # read int syscall
    ecall
    
    mv s0, a0         # save x value
    
    li a7, 4          # print newline syscall
    la a0, newline
    ecall
    
    mv a0, s0         # a0 = x
    jal ra, exp
    mv s0, a0         # s0 = result
    
    li a7, 4          # print message syscall
    la a0, result_msg
    ecall
    
    li a7, 1          # print int syscall
    mv a0, s0         # a0 = result
    ecall             # print result
    
    lw ra, 0(sp)      # Restore return address
    lw s0, 4(sp)      # Restore s0
    addi sp, sp, 8    # Deallocate stack space
    
    # Exit
    li a7, 10
    ecall