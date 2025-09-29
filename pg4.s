.data

ans : .asciiz " MUL OF A*B : "
A : .asciiz "Enter number A : "
B : .asciiz "Enter number B : "

.text 
main:
    li $v0,4
	la $a0,A
	syscall
	
	li $v0,5
	syscall
	move $t0,$v0
	
	li $v0,4
	la $a0,B
	syscall
	
	li $v0,5
	syscall
	move $t1,$v0
	
	li $v0,4
	la $a0,ans
	syscall
	
	mul $t2,$t1,$t0

    li $v0,1
	move $a0,$t2
	syscall
	
	li $v0,10
	syscall


