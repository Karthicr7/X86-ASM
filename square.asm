
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 00h

        mov ah, 0
        mov al, 13h
        int 10h   
        
        mov al, 69
        mov cx, 50
        mov dx, 50

turn_1:
        mov ah, 0ch
        int 10h
        inc cx
        cmp cx, 100
        jnz turn_1

turn_2:
        mov ah, 0ch
        int 10h
        inc dx
        cmp dx, 100
        jnz turn_2

turn_3:
        mov ah, 0ch
        int 10h
        dec cx
        cmp cx, 50
        jnz turn_3

turn_4:
        mov ah, 0ch
        int 10h
        dec dx
        cmp dx, 50
        jnz turn_4

hlt
