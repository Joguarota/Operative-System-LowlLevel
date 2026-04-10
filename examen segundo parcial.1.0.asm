
org 100h 

    
; --- SECCION ASCII (Limitada para que no sea infinita) ---

mov cx, 20    ;Imprimir solo 10 caracteres para probar
mov ah, 0Eh
mov al, 33    ;Caracter '!' inicial
imprimir_ascii:
    int 10h
    inc al
    loop imprimir_ascii


wait_for_key:  ;loop infinito para esperar un dato del teclado 
    ; Mostrar mensaje de salida
    mov dx, offset msg 
    mov ah,09h
    int 21h

    ; Mover cursor segun variable 'pos'
    mov dh,pos   ;Fila
    mov dl,0     ;Columna fila
    mov bh,0     ;Pajina 0
    mov ah,02h   ;Funicion 02h: Mover curso (tenias 01h/08h mezclado)
    int 10h      
  
 
    ; Leer teclado (esperar tecla)    
    mov ah,08h
    int 16h          

    ; Si es ESC (ASCII 27/1Bh), salir
    cmp al, 1Bh
    jz exit 
 
    ; Si no, eco del caracter e incrementar posicion
    mov ah, 0Eh 
    int 10h
    inc pos
    jmp wait_for_key

exit:
    ret

msg db "Press Esc to exit.", 0Dh,0Ah, "$"
pos db 5