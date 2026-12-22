#include <avr/io.h>

;; Este programa enciende los leds de 4bits.sim según la suma de los
;; números guardados en R16 y R17. Si la suma es mayor que 15 enciende
;; el led rojo y apaga el resto para indicar error.

.section .text
.global main

main:

    ;;  Valores a sumar. Deja el resultado en r16
    ldi r16,17
    ldi r17,6
    add r16,r17

    ldi r19, 0x1F
    out _SFR_IO_ADDR(DDRD),r19

    cpi r16, 15
    brlo menor_15

    ;; Si es mayor que 15 solo debo encender el pin 5 (el rojo)
    ldi r16,0x10
    out _SFR_IO_ADDR(PORTD),r16

menor_15:   
    ;; Volcamos r16 con el resultado a PORTD para que muestre
    ;; por los leds
    out _SFR_IO_ADDR(PORTD),r16

bucle:
    rjmp bucle
 
