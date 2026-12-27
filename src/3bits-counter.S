#include <avr/io.h>

;; Este programa muestra un contador secuencial del 0 al 7 con una
;; demora de 1 segundo. Usa el esquema 3bits.sim. Cuando el valor
;; supera el 7 el pin verde se enciende y el programa deja de contar.

.section .text
.global setup


setup:
    ;; Configuramos los pines de PORTD librando TX/RX (pines 2,3,4 y 5)        
    ldi r19, 0x3C   
    out _SFR_IO_ADDR(DDRD),r19

    ;  Configuro el reloj con TOP para 1 s @ 16 MHz / 1024:
    ;    f_tick = 16000000 / 1024 = 15625 Hz
    ;    OCR1A  = 15625 - 1 = 15624 (0x3D08)
    ldi r16, hi8(15624)
    sts OCR1AH, r16
    ldi r16, lo8(15624)
    sts OCR1AL, r16

    ldi r16, 0
    sts TCNT1H, r16
    sts TCNT1L, r16

    ldi r16, 0
    sts TCCR1A, r16
    ldi r16, (1 << WGM12) | (1 << CS12) | (1 << CS10)
    sts TCCR1B, r16

    ;; Cargo el número en r20 y lo desplazamos dos posiciones para que
    ;; libre TX/RX
    ldi r20,0x01
    lsl r20
    lsl r20

    ;; Cargo el límite más alto y lo desplazo también
    ldi r21,0x08
    lsl r21
    lsl r21


bucle:  
espera: 
    ;; Bucle de espera. Leo las banderas del Timer 1.
    ;; Salta si OCR1A 
    in  r16, _SFR_IO_ADDR(TIFR1)  
    sbrs r16, OCF1A
    rjmp espera
    ldi r16, (1 << OCF1A)    ; Limpiar OCF1A escribiendo 1 lógico
    out _SFR_IO_ADDR(TIFR1), r16

    ;; Comparo  r20 con r21
    ;; Si r20 < r21 salta a r20_menor   
    ;; En ese caso solo enciendo el pin 5 (el verde) con 0x20
    inc r20
    cp  r20, r21
    brlo r20_menor
    ldi r19,0x20
    out _SFR_IO_ADDR(PORTD),r19
    rjmp bucle

r20_menor:   
    ;; Volcamos r20 con el resultado a los pines rojos
    out _SFR_IO_ADDR(PORTD),r20
    

    rjmp bucle
 
