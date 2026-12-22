#include <avr/io.h>

.section .text
.global main

main:
    sbi _SFR_IO_ADDR(DDRB), PB5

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

bucle:
espera_1s:
    in  r16, _SFR_IO_ADDR(TIFR1)        ; Leer banderas del Timer1
    sbrs r16, OCF1A                     ; Salta si OCR1A Alcanzó OCR1A? Si sí, salta
    rjmp espera_1s

    ; 5. Limpiar OCF1A escribiendo 1 lógico (no usar CBI aquí)
    ldi r16, (1 << OCF1A)
    out _SFR_IO_ADDR(TIFR1), r16

    sbi _SFR_IO_ADDR(PINB), PB5

    rjmp bucle
