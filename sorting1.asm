
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 00h
      MOV AX,0x8000
      MOV DS,AX
      MOV SI,0x1000
      MOV CL,9
      
COMP:
      MOV DL,9
      MOV SI,0x1000
     
XCHNG:
      MOV AL,[SI]
      CMP AL,[SI+1]
      
      JC NO_CH
      
      XCHG AL,[SI+1]
      MOV [SI],AL
      
NO_CH:
      INC SI
      DEC DL
      JNZ XCHNG
      DEC CL
      JNZ COMP
      HLT

