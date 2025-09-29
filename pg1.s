

.data
 
add1 : .asciiz " |||||||| ADDITION OF N NUMBERS ||||||||  "
A    : .asciiz "\n VALUE OF N :  "
sum1 : .asciiz " \n SUM  = "

.text

main:
    li $v0,4
	la $a0,add1
	syscall
	
	li $v0,4
	la $a0,A
	syscall
	
	li $v0,5
	syscall
	move $t0,$v0
	
	
while :
    beq $t1,$t0,END
	add $t3,$t3,$t1
	add $t1,$t1,1
	j while
	
END :
    li $v0,4
	la $a0,sum1
	syscall
	
	li $v0,1
	move $a0,$t3
	syscall
	
	li $v0,10
	syscall