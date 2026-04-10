.model small
.stack 100h


.data
  ;Buffer para interrupcion 0Ah:[Max][Leidos][Contenido...]
 buffer1 db 2,0,0
 buffer2 db 2,0,0
 
 msg1 db 10,13, "!Datos Iguales! $"
 msg2 db 10,13, "!Datos Diferentes! $"
 msg3 db 10,13, "Ingrese una letra1:   $"
 msg4 db 10,13, "Ingrese una letra2:   $"

.code
 start:
    mov ax,@data
    mov ds,ax

 
      
      
   ;mov al, tcl1
   ;mov bx, tcl2
  
   ;cmp al, tcl2 
   ;jz print
   ;jnz fin
 
 
    ; ---Step1: Read the frist letter ---
    mov dx,offset msg3 
    mov ah,09h  
    int 21h      
    
    mov ah,0Ah   
    mov dx,offset buffer1 
    int 21h      
    
    ;mov bx[si], al                                                                                 
    ;inc si         
    
    ; --- Step2: Read the second letter ---   
    mov dx,offset msg4 
    mov ah,09h   
    int 21h
    
    mov ah,0Ah
    mov dx,offset buffer2
    int 21h      
    ;mov bx[si], al  
    ;inc si
 
    ; --- Comparacion ---
    ;Accedemos al tercer byte del buffer (donde reside el carater real)
    mov al, [buffer1 + 2]
    mov bl, [buffer2 + 2]
    
    cmp al,bl
    je son_iguales ; JE (Jump if Equal) es mas claro que JZ aqui
    
    ;Si no son iguales, continua a fin 
fin:
    mov ah, 09h
    mov dx, offset msg2
    int 21h
    jmp salir
    
son_iguales:
    mov ah, 09h
    mov dx, offset msg1
    int 21h

salir:
    mov ax, 4C00h ; Salir estandar de DOS
    int 21h

end start

;JMP: saltos para continuar con prog (similar a lopp)
;JA: salto cuando el nivel superior es igual a JNBE(jump if above)
;JNBE: saltos cuando el valor no es igual o menor a la condicion
;JAE: saltos cuando el valor es igual  o mayor a la condicon
;JB: salto cuando el vaalor es menor a la condicion
;JBE: salto cuando el valor es menor o igual a la condicion
;JE: saltar cuando el valor es igual
;JNE: saltar cuando el valor no es igual
;   