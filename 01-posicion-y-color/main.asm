; Materia: Lenguajes de Interfaz
; Alumno: Guillermo Enrique Angulo Reynaga
; Horario: 10:00-11:00
; Docente: Dr. José Luis Medina Jiménez
; Práctica: Unidad 4 - Práctica 1 (Posicionamiento del cursor y cambio de colores en consola)
; Descripción: Programa que modifica los colores de texto y fondo en consola, limpia la pantalla,
;              posiciona el cursor en coordenadas específicas mediante Gotoxy y muestra/reemplaza
;              cadenas de texto respondiendo a la pulsación de teclas del usuario.

INCLUDE Irvine32.inc    

.data
    Aviso       BYTE "presione una tecla para continuar ", 0  
    Msg_inicoo  BYTE "ABCD", 0                                ; Cadena inicial a mostrar en pantalla
    reemplazo   BYTE "XY", 0                                  ; Cadena para sobrescribir o reemplazar en pantalla

.code
main PROC               ; Inicio del procedimiento principal

    ; --- 1. Configurar color inicial (texto verde sobre fondo azul) y limpiar consola ---
    mov eax, green + (blue * 16) ; Calcula el atributo de color: primer plano 'green' + fondo 'blue' (desplazado 4 bits / *16)
    call SetTextColor            ; Aplica el color seleccionado para las siguientes salidas en consola
    call Clrscr                  ; Limpia la pantalla completa aplicando el color de fondo actual

    ; --- 2. Mostrar mensaje de aviso y esperar una tecla ---
    mov edx, OFFSET Aviso        ; Carga la dirección de memoria de 'Aviso' en EDX
    call WriteString             ; Imprime el texto de aviso en la posición actual del cursor
    call ReadChar                ; Espera a que el usuario presione una tecla (guarda el carácter en AL)

    ; --- 3. Posicionar cursor en columna 67 (DL) y fila 76 (DH), luego imprimir 'Msg_inicoo' ---
    mov dl, 67                   ; Coordenada horizontal (columna X)
    mov dh, 76                   ; Coordenada vertical (fila Y)
    call Gotoxy                  ; Mueve el cursor de consola a la posición (DL, DH)

    mov edx, OFFSET Msg_inicoo   ; Carga la dirección de 'Msg_inicoo' ("ABCD") en EDX
    call WriteString             ; Escribe la cadena en la nueva posición del cursor
    call ReadChar                ; Pausa hasta que se presione otra tecla

    ; --- 4. Mover cursor a columna 68 (DL) y fila 76 (DH) para imprimir 'reemplazo' ---
    mov dl, 68                   ; Nueva columna X (68)
    mov dh, 76                   ; Misma fila Y (76)
    call Gotoxy                  ; Reposiciona el cursor en consola

    mov edx, OFFSET reemplazo    ; Carga la dirección de 'reemplazo' ("XY") en EDX
    call WriteString             ; Imprime "XY" en la consola
    call ReadChar                ; Espera otra tecla antes de cambiar el esquema de color final

    ; --- 5. Cambiar a color rojo sobre fondo negro, limpiar y finalizar ---
    mov eax, red + (black * 16)  ; Atributo de color: texto rojo sobre fondo negro
    call SetTextColor            ; Aplica el nuevo color
    call Clrscr                  ; Limpia la pantalla con el nuevo fondo

    exit                         
main ENDP

END main
