
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 00h

        MOV AX,0x8000
        MOV DS,AX
        MOV SI,0x1000
        MOV CL,9
          
ITER:   MOV DL,9  
        MOV SI,0x1000
        MOV AL,[SI] 
       

CMPE:   CMP AL,[SI+1]
        JC  LOOT
       
        XCHG [SI+1],AL
        MOV [SI],AL  
        
LOOT:   INC SI
        DEC DL
        JNZ CMPE
        DEC CL
        JNZ ITER
        HLT

END




