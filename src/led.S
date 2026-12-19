#include <avr/io.h>

.section .text
.global main

main:
    sbi _SFR_IO_ADDR(DDRB), PB5     ; PB5 como salida (LED integrado)
    sbi _SFR_IO_ADDR(PORTB), PB5    ; Pone PB5 a nivel ALTO (encendido)

bucle:
    rjmp bucle                      ; Bucle infinito sin salir de main
