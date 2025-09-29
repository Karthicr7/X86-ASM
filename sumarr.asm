

.data

str1    : .asciiz "SUM OF ARRAY IS :"
array1  : .word 1 ,2 ,3 ,4 ,5 ,6 ,7 ,8 ,9 ,10
length1 : .word 10

.text

main:
     li $v0,4
	 la $a0,str1
     syscall
	 
	 la $t0,array1
	 lw $t1,length1
	 li $t2,0   #i
	 li $t3,0  #sum
     
sum:
    lw $t4,($t0)
    add $t3,$t3,$t4
	add $t2,$t2,1
	add $t0,$t0,4
	
	beq $t2,$t1,end
	j sum

end:
   li $v0,1
   move $a0,$t3
   syscall
   
   li $v0,10
   syscall   
    	