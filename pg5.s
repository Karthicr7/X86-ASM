.data
AREA: .asciiz "AREA OF CIRCLE IS: "
pi:   .float 3.14
rad:  .asciiz "Enter the radius of the circle: "

.text
main:
    li $v0, 4
    la $a0, rad
    syscall

    li $v0, 6
    syscall
    mov.s $f8, $f0  

    l.s $f2, pi

    mul.s $f4, $f8, $f8  
    mul.s $f6, $f4, $f2  

    li $v0, 4
    la $a0, AREA
    syscall

    li $v0, 2
    mov.s $f12, $f6  
    syscall

    li $v0, 10
    syscall
