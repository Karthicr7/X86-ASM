
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

ORG 00h

       MOV AX,0x8000
       MOV DS,AX
       MOV SI,0x1000
       MOV CL,12
       
LOOP1:
      MOV AH,1
      int 21h
      MOV [SI],AL 
      INC SI
      DEC CL
      JNZ LOOP1
      
LOOP2:
      MOV AH,2
      MOV DL,[SI]
      int 21h
      CMP SI,0x1000 
      JZ EXIT
      DEC SI 
      JNZ LOOP2
     
      
EXIT:
     HLT 
 
END



