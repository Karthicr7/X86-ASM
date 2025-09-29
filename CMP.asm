
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


ORG 00h

       MOV AX,0x8000
       MOV DS,AX
       MOV SI,0x1000 
       MOV CH,3
       MOV DI,0x1010
       
LOOP1:
       MOV AX,[SI+6]
       MOV BX,[DI+6]
       CMP AX,BX
       JC CMP1
       JZ EQUAL 
       MOV CL,1
       HLT
       
       
       
       
       
       
CMP1:
     MOV DL,1
     HLT


EQUAL:
      DEC SI
      DEC SI
      DEC DI
      DEC DI 
      DEC CH
      JNZ LOOP1
      HLT


