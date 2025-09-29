
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 00h
       MOV AX,0x8000
       MOV DS,AX
       MOV SI,0x1000
       MOV CL,10
    
INPUT:  
       MOV AH,1
       int 21h
       MOV [SI],AL
       INC SI
       DEC CL
       JNZ INPUT

OUTPUT:
       
       MOV AH,2
       MOV DL,[SI]
       int 21h
       CMP SI,0x1000 
       JZ ENDI
       DEC SI
ENDI:  JNZ OUTPUT
       HLT 
       
END





