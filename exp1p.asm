
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_OR00h
     

ORG 00h
  
           MOV AX,0x8000
           MOV DS,AX
           MOV SI,0x1000
           MOV DI,0x2000 
           MOV CL,10
       
Transfer:  MOV AL,[SI]
           MOV [DI],AL   
           INC SI
           INC DI
           DEC CL
           JNZ Transfer
           HLT
           
END




