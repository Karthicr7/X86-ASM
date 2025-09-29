.data

Area  : .asciiz "Area of parallelpiped :"
sidea : .word 12
sideb : .word 10
sidec : .word 7

.text
main:
    
	lw $a0,sidea
	move $t0,$a0
	
	lw $a0,sideb
	move $t1,$a0
	
	lw $a0,sidec
	move $t2,$a0
	#area= 2*(a*b + b*c + a*c)
	mul $t3,$t0,$t1
	mul $t4,$t1,$t2
	mul $t5,$t0,$t2
	add $t6,$t3,$t4
	add $t7,$t6,$t5
	mul $t8,$t7,2
	
	li $v0,4
	la $a0,Area
	syscall
	
	li $v0,1
	move $a0,$t8
	syscall
	
	li $v0,10
	syscall
	