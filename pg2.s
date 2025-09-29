.data

name : .asciiz " KAKA 777 "

.text
main:
    li $v0,4
	la $a0,name
	syscall
	
	li $v0,10
	syscall