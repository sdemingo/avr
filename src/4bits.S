#include <avr/io.h>

;; Este programa enciende los leds conectados a los pines P0,P1,P2 y
;; P3 de forma que muestren el número binario cargado en el registro
;; R17

.section .text
.global main

main:
    ldi r16, 0x0F
    out _SFR_IO_ADDR(DDRD),r16

    ldi r17,0x01
    out _SFR_IO_ADDR(PORTD),r17

bucle:
    rjmp bucle
 
