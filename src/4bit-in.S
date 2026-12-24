#include <avr/io.h>

;; Este programa enciende los leds de 4bits.sim según la suma de los
;; números introducidos a través de los pines de PORTB (0 - 6).  El
;; primer sumando lo pilla de los 3 pines más bajos de PINB y el
;; segundo lo toma de los tres pines siguientes PINB(3-5).


.section .text
.global main

main:

    ;; Configuramos los pines de entrada
    ldi r19, 0x00
    out _SFR_IO_ADDR(DDRB),r19  

    ;; Configuramos los pines de salida
    ldi r19, 0x1F
    out _SFR_IO_ADDR(DDRD),r19

entrada:    
    ;;  Valores a sumar. Deja el resultado en r16
    in  r20, _SFR_IO_ADDR(PINB)    ; Lee el estado físico actual de los pines B
    mov r16, r20
    andi r16, 0x07                  ; Primer sumando (3 bits mas bajos de PINB)

    mov  r17, r20
    andi r17, 0x38                  ; Segundo sumando (3 bits mas altos de PINB)
    lsr  r17
    lsr  r17
    lsr  r17

    add r16,r17                 ; Sumo los dos sumandos

    ;; Volcamos r16 con el resultado a PORTD para que muestre
    ;; por los leds
    out _SFR_IO_ADDR(PORTD),r16

bucle:
    rjmp entrada
 
