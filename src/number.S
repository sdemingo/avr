#include <avr/io.h>

;; Este programa muestra un número en dice.sim. El número se mapea en
;; PORTB por completo usando las constantes definidas al inicio

.section .text
.global main

.equ CERO, 0x3F
.equ UNO, 0x06

    ;; Guardo los valores: "0, 1, 2, 3, 4 ,5, 6, Err". Provoco que sean
    ;; pares para que no se desalinee el código
numeros:
    .byte 0x3F, 0x06, 0x5B, 0x4F, 0x66, 0x6D, 0x7D, 0x79

main:
    ldi r19, 0xFF    ;; Configuramos todos los pines de PORTB como salida       
    out _SFR_IO_ADDR(DDRD),r19

numero: 
    ldi r30, lo8(numeros)       ; Cargo la base del array en el puntero Z
    ldi r31, hi8(numeros)  
    ldi r16, 7                  ; Índice al que apunto (no hay control de overflow)
    add r30,r16                 ; Apunto al índice
    
    lpm r20,Z                   ; Meto en r20 el valor apuntado por el puntero Z

    ;; Volcamos el número mapeado en r20 al display
    out _SFR_IO_ADDR(PORTD),r20

bucle:
    rjmp bucle
 
