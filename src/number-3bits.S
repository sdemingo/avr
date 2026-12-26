#include <avr/io.h>

;; Este programa muestra un número en dice-3bits.sim. Los códigos
;; numéricos están pensados para mapear el número en binario del 0 al
;; 7 y el led verde para mostrar un código de Error o Estado. 

.section .text
.global main


main:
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

bucle:  
espera: 
    ;; Bucle de espera. Leo las banderas del Timer 1.
    ;; Salta si OCR1A 
    in  r16, _SFR_IO_ADDR(TIFR1)  
    sbrs r16, OCF1A
    rjmp espera
    ldi r16, (1 << OCF1A)    ; Limpiar OCF1A escribiendo 1 lógico (no usar CBI aquí)    
    out _SFR_IO_ADDR(TIFR1), r16

    
    ;; Muestro el número guardado en r20,  incremento y repito bucle
    out _SFR_IO_ADDR(PORTD),r20
    inc r20
    rjmp bucle
 
