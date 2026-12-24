#include <avr/io.h>

;; Este programa muestra un número en dice.sim. El número se mapea en
;; PORTB por completo usando las constantes definidas al inicio

.section .text
.global main

.equ CERO, 0x3F
.equ UNO, 0x06

numeros:
    .byte 0x3F, 0x06, 0x5B, 0x4F            ; 0, 1, 2, 4

main:
    ;; Configuramos todos los pines de PORTB como salida
    ldi r19, 0xFF
    out _SFR_IO_ADDR(DDRD),r19

numero: 
    ldi r30, lo8(numeros)       ; Cargo la base del array en el puntero Z
    ldi r31, hi8(numeros)  
    ldi r16, 3                  ; Índice al que apunto (no hay control de overflow)
    add r30,r16                 ; Apunto al índice
    
    lpm r20,Z                   ; Meto en r20 el valor apuntado por el puntero Z

    ;; Volcamos el número mapeado en r20 al display
    out _SFR_IO_ADDR(PORTD),r20

bucle:
    rjmp bucle
 
