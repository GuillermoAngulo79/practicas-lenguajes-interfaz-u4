# practicas-lenguajes-interfaz-u4
Prácticas de la Unidad 4 de Lenguajes de Interfaz (Dr. José Luis Medina Jiménez).
# practicas-lenguajes-interfaz-u4
# U4 Prácticas de Lenguajes de Interfaz


* **Materia:** Lenguajes de Interfaz
* **Unidad:** Unidad 4
* **Alumno:** Guillermo Enrique Angulo Reynaga
* **Horario:** 10:00-11:00
* **Docente:** Dr. José Luis Medina Jiménez

---

##  Estructura y Descripción de Prácticas

| N° | Carpeta / Archivos | Descripción del Programa | Comprobación al Ejecutar |
|---|---|---|---|
| 1 | `01-posicion-y-color/`<br>• [main.asm](01-posicion-y-color/main.asm) | Cambia colores de texto y fondo (`SetTextColor`), limpia consola (`Clrscr`), ubica el cursor con `Gotoxy` (`DL` y `DH`) y muestra/reemplaza cadenas al pulsar teclas. | Se comprobó el cambio de colores de consola, la pausa con `ReadChar` y el posicionamiento/reemplazo de texto en pantalla. |
| 2 | `02-programacion-hibrida/`<br>• [sumar.asm](02-programacion-hibrida/sumar.asm)<br>• [main.c](02-programacion-hibrida/main.c) | Integra C y ensamblador (MASM) usando `__stdcall` / `PROC PUBLIC`: el código en C invoca la función `Sumar` escrita en ensamblador y muestra el resultado. | Se comprobó que `Sumar(30, -25)` en ensamblador retorna `5` en `EAX` y C imprime `Resultado : 5` correctamente. |
| 3 | `03-unidades-almacenamiento/`<br>• [consulta_unidades.asm](03-unidades-almacenamiento/consulta_unidades.asm) | Consulta las unidades lógicas con `GetLogicalDrives`, identifica unidades extraíbles (`DRIVE_REMOVABLE`) mediante `GetDriveTypeA` y refresca la lista hasta pulsar `ESC`. | Se comprobó la detección de unidades USB conectadas/desconectadas al pulsar teclas, el aviso cuando no hay dispositivo y la salida limpia con `ESC`. |
