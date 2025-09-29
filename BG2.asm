
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 00h

mov ax, 0x8000   ; Set data segment
mov ds, ax
mov cl, 10       ; Set counter to 10
mov si, 0x1000   ; Set starting address in SI

;input:
 ;   mov ah, 1       ; Keyboard input function
 ;   int 21h         ; Read a character
 ;   mov [si], al    ; Store character in memory
  ;  inc si          ; Increment memory pointer
  ;  dec cl          ; Decrement counter
  ;  jnz input       ; Repeat if counter is not zero
  
output:
    mov al, [si]    ; Load character from memory
    mov ah, 0x0E    ; Console output function
    int 10h         ; Print character
    cmp si, 0x1000  ; Check if all characters are processed
    jz endit        ; If done, jump to endit
    dec si          ; Decrement pointer
    jnz output      ; Repeat if not done

endit:
    hlt             ; Halt execution

end
      




