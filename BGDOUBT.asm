
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 00h
      MOV AX,0x8000
      MOV DS,AX
      MOV SI,0x1000
      MOV DL,5
      MOV AX,[SI]
START:  
      CLC 
      MOV BX,[SI+2]  
      ADC AX,BX 
      INC SI
      INC SI
      JC HI
      DEC DL
      JNZ START 
      MOV [SI+20],AX
      MOV [SI+22],CL
      HLT
      
HI:   
      INC CL 
      DEC DL 
      JNZ START 
      MOV [SI+20],AX
      MOV [SI+22],CL
      HLT
   
    
     



