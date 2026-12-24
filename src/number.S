#include <avr/io.h>

;; Este programa muestra un número en dice.sim. El número se mapea en
;; PORTB por completo usando las constantes definidas al inicio

.section .text
.global main

.equ CERO, 0x3F
.equ UNO, 0x06

main:
    ;; Configuramos todos los pines de PORTB como salida
    ldi r19, 0xFF
    out _SFR_IO_ADDR(DDRD),r19

numero: 

    ldi r20, UNO

    ;; Volcamos el número mapeado en r20 al display
    out _SFR_IO_ADDR(PORTD),r20

bucle:
    rjmp bucle
 
