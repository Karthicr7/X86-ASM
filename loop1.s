.data
m1  : .asciiz "Enter a number: "
m2  : .asciiz "The elements of the array are: \n"
m3  : .ascii "\n"
arr : .space 20        # Allocating space for 5 words (4 bytes each)
l   : .word 5          # Array size = 5

.text
.globl main

main:

    # Initialize variables
    la $t1, arr         # $t1 points to the start of the array
    lw $t0, l           # Load the array size into $t0
    li $t2, 0           # Loop counter

# Input Loop
loop:
    beq $t2, $t0, print1  # If counter == size, go to print1

    # Prompt user to enter a number
    li $v0, 4
    la $a0, m1
    syscall

    # Read user input
    li $v0, 5
    syscall

    # Store the input in the array
    sw $v0, 0($t1)      # Store input at address in $t1
    add $t1, $t1, 4     # Move $t1 to the next word
    add $t2, $t2, 1     # Increment counter

    j loop              # Repeat the loop

# Print Array
print1:
    li $v0, 4
    la $a0, m2          # Print the message
    syscall

    la $t1, arr         # Reset $t1 to the start of the array
    lw $t0, l           # Reload the array size
    li $t2, 0           # Reset loop counter

loopp:
    beq $t2, $t0, end   # If counter == size, end the program

    # Print the current array element
    li $v0, 1
    lw $a0, 0($t1)      # Load the value at $t1 into $a0
    syscall

    add $t1, $t1, 4     # Move $t1 to the next word
    add $t2, $t2, 1     # Increment counter

    j loopp             # Repeat the loop

# Exit Program
end:
    li $v0, 10          # Exit syscall
    syscall
