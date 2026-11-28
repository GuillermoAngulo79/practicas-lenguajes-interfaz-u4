; Materia: Lenguajes de Interfaz
; Alumno: Guillermo Enrique Angulo Reynaga
; Horario: 10:00-11:00
; Docente: Dr. José Luis Medina Jiménez
; Práctica: Unidad 4 - Práctica 3 (Consulta de unidades de almacenamiento y detección de una nueva unidad)
; Descripción: Programa que consulta las unidades lógicas del sistema mediante las APIs de Windows
;              GetLogicalDrives y GetDriveTypeA (kernel32.lib), filtra las unidades extraíbles (USB)
;              y permite refrescar la detección al conectar o desconectar dispositivos hasta pulsar ESC.

INCLUDE Irvine32.inc            
INCLUDELIB kernel32.lib         

GetLogicalDrives PROTO STDCALL                        ; Prototipo de API: devuelve una máscara de bits con unidades activas en EAX
GetDriveTypeA    PROTO STDCALL, lpRootPathName:PTR BYTE ; Prototipo de API: recibe la ruta raíz (ej. "A:\") y devuelve el tipo de unidad en EAX

DRIVE_REMOVABLE EQU 2           ; Constante de la API de Windows: 2 indica unidad extraíble (USB), 3 disco fijo, etc.

.data
    titulo      BYTE "Unidades Disponibles:", 0                      ; Encabezado de la lista en consola
    aviso       BYTE "Conecta o quita la USB y presiona una tecla...", 0 ; Instrucción para forzar un nuevo escaneo
    salir       BYTE "Presione ESC para terminar el proceso", 0       ; Indicación para salir del ciclo principal
    error       BYTE "No se encontro ningun dispositivo", 0          ; Mensaje mostrado si falla la API o no hay USB
    unidad      BYTE "A:\", 0                                        ; Cadena mutable que representa la ruta raíz a evaluar
    mascara     DWORD ?                                             ; Almacena el mapa de bits devuelto por GetLogicalDrives
    encontrados BYTE 0                                              ; Contador de unidades extraíbles detectadas en el ciclo

.code
main PROC                       ; Inicio del procedimiento principal
Actualizar:
    call Clrscr                 ; Limpia la pantalla en cada actualización del escaneo

    mov edx, OFFSET titulo      ; Carga la dirección de 'titulo' en EDX
    call WriteString            ; Imprime "Unidades Disponibles:"
    call Crlf                   ; Salto de línea

    INVOKE GetLogicalDrives     ; Llama a la API de Windows; bit 0 = A:, bit 1 = B:, ..., bit 25 = Z:
    cmp eax, 0                  ; Comprueba si EAX es 0 (un retorno de 0 indica fallo al obtener unidades)
    je ErrorLectura             ; Si la API falló, salta al bloque de error

    mov mascara, eax            ; Guarda la máscara de bits de unidades disponibles
    mov unidad, 'A'             ; Reinicia el primer carácter de la cadena "A:\" para iniciar desde A:
    mov encontrados, 0          ; Reinicia el contador de unidades USB encontradas en esta pasada

Revisar:
    test mascara, 1             ; Evalúa el bit menos significativo (bit 0) sin modificar 'mascara'
    jz Siguiente                ; Si el resultado es cero (ZF=1), esta letra de unidad no existe/no está montada

    ; La unidad existe; ahora consultamos su tipo con la API de Windows
    INVOKE GetDriveTypeA, OFFSET unidad ; Pasa el puntero a "A:\" (o la letra actual) y devuelve el tipo en EAX
    cmp eax, DRIVE_REMOVABLE    ; Compara el tipo devuelto con 2 (DRIVE_REMOVABLE)
    jne Siguiente               ; Si no es una unidad extraíble (por ejemplo, es disco duro o CD/red), pasa a la siguiente

    mov edx, OFFSET unidad      ; Carga la dirección de la cadena de la unidad USB (ej. "E:\")
    call WriteString            ; Muestra la letra de la unidad USB detectada
    call Crlf                   ; Salto de línea
    inc encontrados             ; Incrementa en 1 el contador de USB detectadas

Siguiente:
    shr mascara, 1              ; Desplaza 'mascara' 1 bit a la derecha para colocar la siguiente unidad en el bit 0
    inc unidad                  ; Avanza la letra ASCII de la unidad ('A' -> 'B' -> 'C'...)

    cmp unidad, 'Z'             ; Compara si ya se evaluó hasta la letra 'Z'
    jbe Revisar                 ; Mientras unidad <= 'Z', continúa revisando las demás letras

    ; Una vez revisadas todas las letras de la A a la Z, verifica si se encontró al menos una USB
    cmp encontrados, 0          ; ¿El contador de USB sigue en 0?
    je ErrorLectura             ; Si no se detectó ninguna USB, muestra el mensaje de error
    jmp Esperar                 ; Si sí hubo USB, salta a 'Esperar' para no caer en 'ErrorLectura'

ErrorLectura:
    mov edx, OFFSET error       ; Carga la dirección del mensaje de error/ausencia de dispositivo
    call WriteString            ; Imprime "No se encontro ningun dispositivo"
    call Crlf                   ; Salto de línea

Esperar:
    call Crlf                   ; Espacio visual antes de los avisos
    mov edx, OFFSET aviso       ; Carga el mensaje para conectar/quitar USB y pulsar tecla
    call WriteString            ; Imprime el aviso
    call Crlf                   ; Salto de línea

    mov edx, OFFSET salir       ; Carga la instrucción para salir con ESC
    call WriteString            ; Imprime "Presione ESC para terminar el proceso"
    call Crlf                   ; Salto de línea

    call ReadChar               ; Espera una pulsación de tecla y guarda el código ASCII en AL
    cmp al, 27                  ; Compara AL con 27 
    jne Actualizar              ; Si no se presionó ESC repite el escaneo desde 'Actualizar'

    exit                        ; Finaliza el programa cuando se presiona ESC
main ENDP

END main
