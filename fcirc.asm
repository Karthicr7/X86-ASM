
.data

str1 : .asciiz " AREA OF CIRCLE "
str2 : .asciiz "Enter the radius of the cicle :"
pi   : .float 3.14
area : .float 0.0
radi : .float 0.0

.text

main:
    li $v0,4
	la $a0,str1
	syscall
	
	li $v0,4
	la $a0,str2
	syscall
	
	li $v0,6
	syscall
	mov.s $f6, $f0    

    l.s $f4, pi       
    mul.s $f2, $f6, $f6  
    mul.s $f8, $f4, $f2 

    # Print the area
    mov.s $f12, $f8  
    li $v0, 2       
    syscall
	
	li $v0,10
	syscall
	
	