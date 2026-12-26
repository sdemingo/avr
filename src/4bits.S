#include <avr/io.h>

;; Este programa enciende los leds conectados a los pines P2,P3,P4 y
;; P5 de forma que muestren el número binario cargado en el registro
;; R17

.section .text
.global main

main:
    ldi r16, 0x1C
    out _SFR_IO_ADDR(DDRD),r16

    ldi r17,0x07
    lsl r17                     ;Desplazo dos posiciones para librar los pines de RX y TX
    lsl r17
    out _SFR_IO_ADDR(PORTD),r17

bucle:
    rjmp bucle
 
