

.data
str1: .asciiz "Enter the Number: "
str2: .asciiz "The factorial of the given number is: "
no:   .word 0
ans:  .word 0

.text
.globl main
main:
    # Print "Enter the Number:"
    li $v0, 4
    la $a0, str1
    syscall

    # Read an integer input
    li $v0, 5
    syscall
    sw $v0, no  # Save input to 'no'

    # Load input and call factorial function
    lw $a0, no
    jal fact
    sw $v0, ans  # Save result to 'ans'

    # Print "The factorial of the given number is:"
    li $v0, 4
    la $a0, str2
    syscall

    # Print the factorial result
    li $v0, 1
    lw $a0, ans
    syscall

    # Exit the program
    li $v0, 10
    syscall



.globl fact
fact:
    # Base case: if n == 0, return 1
    li $v0, 1          # Default return value
    beq $a0, 0, fact_end

    # Recursive case: n * fact(n-1)
    subu $sp, $sp, 8   # Create stack frame
    sw $ra, 0($sp)     # Save return address
    sw $a0, 4($sp)     # Save current value of $a0

    sub $a0, $a0, 1    # n-1
    jal fact           # Recursive call

    lw $a0, 4($sp)     # Restore original $a0
    mul $v0, $a0, $v0  # n * fact(n-1)

    lw $ra, 0($sp)     # Restore return address
    addu $sp, $sp, 8   # Restore stack pointer

fact_end:
    jr $ra             # Return to caller

	
	