.data
ans : .asciiz " SUM OF A + B : "
noa : .word 10
nob : .word 20


.text
main:
   
	lw $a0,noa
    move $t0,$a0
	
	lw $a0,nob
    move $t1,$a0
	
	
	
	add $t3,$t1,$t0
	
	li $v0,4
	la $a0,ans
	syscall
	
	li $v0,1
	move $a0,$t3
	syscall
	
	li $v0,10
	syscall