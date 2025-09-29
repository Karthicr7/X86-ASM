
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


ORG 00h

      MOV AX,0x8000
      MOV DS,AX
      MOV SI,0x1000
      
      MOV AX,[SI]
      MOV BX,[SI+4]
      ADD AX,BX
      MOV [0x1010],AX
      MOV AX,[SI+2]
      MOV BX,[SI+6]
      ADC AX,BX
      MOV [0x1012],AX
      HLT

END

