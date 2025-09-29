
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 00h

           MOV SI,0x1000
           MOV DI,0x1000
           MOV DL,5
       
Transfer:  MOV AX,0x8000
           MOV DS,AX
           MOV BX,[SI]
           MOV CX,0x9000
           MOV DS,CX
           MOV [DI],BX
           ADD SI,2
           ADD DI,2
           DEC DL
           JNZ Transfer
           HLT
           
END




