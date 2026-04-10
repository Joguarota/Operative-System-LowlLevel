name 'examen prueba'
;Desplasamiento
             
.model             
.stack 100h

.data
    ; Mensaje de la Universidad  
    UCQ     db 13,10, "Universidad Cuauhtemoc Campus Queretaro $"
    Materia db 13,10, "Programacion Ensambrador y Microprocesador $"
    NomP    db 13,10, "Jose Guadalupe Rodriguez Tadeo $"
    MatP    db 13,10, "Matricula; ***** $"
    
    
    Mensage    db 13,10, "Cuantos datos de sucesion deseas ver? (1-9) $"
    numerror   db 13,10, "el numero es Incorrecto $"
    msg_fin    db 13,10, "Sucesion terminada. $" 
    
; add your code here
.code
begin:
    mov ax, @data
    mov ds, ax
       
    
    
    ; --- PRESENTACION ---
                
    lea dx,UCQ
    mov ah,09h
    int 21h
         
    lea dx,  Materia
    int 21h
        
    lea dx, NomP
    int 21h
        
    lea dx, MatP
    int 21h            
        
inicio:                
    ; --- SOLICITAR NUMERO ---    
    lea dx, Mensage
    mov ah,09h
    int 21h
        
    ; Leer un solo carater (ah=01h)
    mov ah,01h
    int 21h
    
    ; Validar si es un numero (ASCII 49-57 para 1-9)
    cmp al, '1'
    jb error
    cmp al, '9'
    ja error
    
    sub al, 48      ; Comvertir ASCII a  valor numerico
    mov cl, al      ; CL sera nuestro contardor de iteracciones
    xor ch, ch      ; Limpiar CH para que CX se exacto
    
    
    ; --- LOGICA DE FIBONACCI ---
    ; Usaremos; AL = anterior, BL = actual
    mov al, 0
    mov bl, 1
    
    mov ah, 09h
    lea dx, msg_fin ; Preparamos para el final, pero primero el bucle
    
ciclo_fibo:
    push ax         ;Guardemos AL (nuertro numero actual de la serie)
    
    
    ; Imprimir el numero actual (comvertir a ASCII)
    add al, 48
    mov dl, al
    mov ah, 02h
    int 21h
    
    ; Imprimir  un espacio para separar
    mov dl, ' '
    int 21h
    
    
    pop ax          ; Recuperamos el valor numerico
    
    ; Calcular siguiente: Siguiente = AL + BL
    mov dl, al      ; Temporal
    add al, bl      ; Nuevo numero en AL
    mov bl, dl      ; El anterior AL ahora es el numero BL
     
     
    loop ciclo_fibo ; Decremento CX y salta si no es 0
     
     
    jmp exit
    
    
error:
    lea dx, numerror
    mov ah, 09h
    int 21h
    jmp inicio
    
    
exit:
    mov ax, 4C00h    ; Retornar control al SO
    int 21h
    
      
end begin 




