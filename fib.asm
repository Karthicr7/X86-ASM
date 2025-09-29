.data
str1: .asciiz "Enter the Number: "
str2: .asciiz "The Fibonacci of the given number is: "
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

    # Load input and call Fibonacci function
    lw $a0, no
    jal fibonacci
    sw $v0, ans  # Save result to 'ans'

    # Print "The Fibonacci of the given number is:"
    li $v0, 4
    la $a0, str2
    syscall

    # Print the Fibonacci result
    li $v0, 1
    lw $a0, ans
    syscall

    # Exit the program
    li $v0, 10
    syscall

.globl fibonacci
fibonacci:
    # Debug: Print current value of $a0
    li $v0, 4
    la $a0, str1  # Modify 'str1' or use a new debug string if needed
    syscall

    # Base case: fib(0) = 0
    li $v0, 0            # Return 0 for fib(0)
    beq $a0, 0, fibonacci_end

    # Base case: fib(1) = 1
    li $v0, 1            # Return 1 for fib(1)
    beq $a0, 1, fibonacci_end

    # Recursive case: fib(n) = fib(n-1) + fib(n-2)
    subu $sp, $sp, 12    # Create stack frame (3 slots: $ra, $a0, temp result)
    sw $ra, 0($sp)       # Save return address
    sw $a0, 4($sp)       # Save current value of $a0

    # Compute fib(n-1)
    sub $a0, $a0, 1      # n-1
    jal fibonacci         # Recursive call for fib(n-1)
    move $t0, $v0        # Save result of fib(n-1) in $t0

    # Debug: Print fib(n-1)
    li $v0, 1
    move $a0, $t0
    syscall

    # Compute fib(n-2)
    lw $a0, 4($sp)       # Restore original $a0
    sub $a0, $a0, 2      # n-2
    jal fibonacci         # Recursive call for fib(n-2)
    move $t1, $v0        # Save result of fib(n-2) in $t1

    # Debug: Print fib(n-2)
    li $v0, 1
    move $a0, $t1
    syscall

    # Add fib(n-1) and fib(n-2)
    add $v0, $t0, $t1    # fib(n) = fib(n-1) + fib(n-2)

    # Restore saved values
    lw $a0, 4($sp)       # Restore original $a0
    lw $ra, 0($sp)       # Restore return address
    addu $sp, $sp, 12    # Restore stack pointer

fibonacci_end:
    # Debug: Print final result
    li $v0, 1
    syscall

    jr $ra               # Return to caller


	