
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 00h

       MOV AX,0x8000
       MOV DS,AX
       MOV CL,5
       MOV SI,0x1000 
       MOV AX,[SI]
      
LOOP1:  
       MOV BX,[SI+2]
       ADD AX,BX
       INC SI 
       INC SI
       JNC COUNT
       INC DL

COUNT: 
      DEC CL
      JNZ LOOP1
      MOV [0x1010],AX
      MOV [0x1012],DL
      HLT 
       




