
.data

dis : .asciiz " DISPLAY TO NUMBERS :"
spcae : .asciiz " "
array : .word 10 ,11 ,12 ,13 ,14 ,15 ,15 ,16 ,17, 18

.text
main:
    li $v0,4
	la $a0,dis
	syscall
	
	la $t0,array
	li $t1,10
	li $t2,0
	
loop:
    beq $t2,$t1,end
    lw $t4,($t0)
	
	li $v0,1
	move $a0,$t4
	syscall
	
	li $v0,4
	la $a0,spcae
	syscall
	
	add $t0,$t0,4
	add $t2,$t2,1
	j loop
	
	
	
end:
    li $v0,10
	syscall