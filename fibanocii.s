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
    # Base cases: fib(0) = 0, fib(1) = 1
    li $v0, 0                   # Default return value for fib(0)
    beq $a0, 0, fibonacci_end   # If n == 0, return 0

    li $v0, 1                   # Return 1 for fib(1)
    beq $a0, 1, fibonacci_end   # If n == 1, return 1

    # Recursive case: fib(n) = fib(n-1) + fib(n-2)
    subu $sp, $sp, 8            # Create stack frame (space for $ra and $a0)
    sw $ra, 0($sp)              # Save return address
    sw $a0, 4($sp)              # Save current value of $a0

    # Compute fib(n-1)
    sub $a0, $a0, 1             # n-1
    jal fibonacci               # Recursive call for fib(n-1)
    move $t0, $v0               # Save result of fib(n-1) in $t0

    # Compute fib(n-2)
    lw $a0, 4($sp)              # Restore original $a0
    sub $a0, $a0, 2             # n-2
    jal fibonacci               # Recursive call for fib(n-2)
    move $t1, $v0               # Save result of fib(n-2) in $t1

    # Add fib(n-1) and fib(n-2)
    add $v0, $t0, $t1           # fib(n) = fib(n-1) + fib(n-2)

    # Restore saved values and return
    lw $a0, 4($sp)              # Restore original $a0
    lw $ra, 0($sp)              # Restore return address
    addu $sp, $sp, 8            # Restore stack pointer

fibonacci_end: 
    jr $ra                      # Return to caller
