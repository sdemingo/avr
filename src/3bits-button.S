#include <avr/io.h>

;; Este programa enciende el led del pin2 mientras pulsamos el botón. Usado en 3bits.sim1

.section .text
.global setup


setup:
    ;;  Configuro botón de entrada
    cbi  _SFR_IO_ADDR(DDRB), PB0
    sbi  _SFR_IO_ADDR(PORTB), PB0

    ;; Configuro el led de salida en el pin 2
    sbi _SFR_IO_ADDR(DDRD), PD2


bucle:  
    in  r19,_SFR_IO_ADDR(PINB)          ; Leo todo PORTB
    andi r19,0x01                       ; Aislo el botón

    cpi r19,1                           ; Si en r19 hay 1 salto a pulsado
    breq pulsado

    cbi _SFR_IO_ADDR(PORTD), PD2        ; Led a 0
    rjmp bucle

pulsado:     
    sbi _SFR_IO_ADDR(PORTD), PD2        ; Led a 1
    rjmp bucle

