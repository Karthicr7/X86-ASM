
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 00h
      
      MOV AX,0x8000
      MOV DS,AX
      MOV SI,0x1000
      MOV AX,[SI]
      MOV BX,[SI+2]
      MUL BX
      MOV [SI+4],AX
      MOV [SI+6],DX
      HLT
END



