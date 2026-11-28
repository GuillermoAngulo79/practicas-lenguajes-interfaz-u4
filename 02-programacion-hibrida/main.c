/*
 * Materia: Lenguajes de Interfaz
 * Alumno: Guillermo Enrique Angulo Reynaga
 * Horario: 10:00-11:00
 * Docente: Dr. José Luis Medina Jiménez
 * Práctica: Unidad 4 - Práctica 2 (Programación híbrida C y Ensamblador - Módulo C)
 * Descripción: Programa principal en C que declara e invoca la función externa 'Sumar' implementada
 *              en ensamblador utilizando la convención de llamada __stdcall e imprime el resultado.
 */

#include <stdio.h>          /* Biblioteca estándar de entrada/salida para usar printf */

/* Prototipo de la función externa definida en ensamblador con convención __stdcall */
int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 30;       /* Primer sumando entero */
    int segundo = -25;      /* Segundo sumando entero (negativo para probar suma con signo) */

    /* Invoca la rutina en ensamblador: 30 + (-25) = 5 */
    int resultado = Sumar(primero, segundo);

    printf("Resultado : %d\n", resultado); /* Muestra en consola: Resultado : 5 */

    return 0;               /* Indica que el programa finalizó correctamente */
}
