; Materia: Lenguajes de Interfaz
; Alumno: Guillermo Enrique Angulo Reynaga
; Horario: 10:00-11:00
; Docente: Dr. José Luis Medina Jiménez
; Práctica: Unidad 4 - Práctica 2 (Programación híbrida C y Ensamblador - Módulo ASM)
; Descripción: Define el procedimiento público 'Sumar' compatible con llamadas desde C (_stdcall),
;              recibiendo dos enteros con signo de 32 bits (SDWORD) y devolviendo su suma en EAX.

INCLUDE Irvine32.inc        
option casemap:none         ; Hace que los nombres de símbolos sean sensibles a mayúsculas/minúsculas 

.data
    ; No se requieren variables globales adicionales; los argumentos llegan por la pila

.code
; Procedimiento visible externamente (PUBLIC) que recibe dos enteros de 32 bits con signo
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD

    mov eax, primero        ; Carga el primer parámetro ('primero') en el registro EAX
    add eax, segundo        ; Suma el segundo parámetro ('segundo') al valor acumulado en EAX
                            ; Por convención de retorno en x86 (32 bits), el resultado queda en EAX

    ret                     ; Regresa al código en C y limpia automáticamente los parámetros de la pila 
Sumar ENDP

END
