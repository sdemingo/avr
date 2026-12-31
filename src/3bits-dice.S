    #include <avr/io.h>

;; Este programa enciende los tres leds de 3bits.sim1 en base a un
;; número aleatorio que se calcula con los bits sacados de un
;; timer. El número se muestra cada vez que se pulsa el botón de pin8.

.section .text
.global setup


setup:
    ;;  Configuro botón de entrada en PB0 o pin8
    cbi  _SFR_IO_ADDR(DDRB), PB0
    sbi  _SFR_IO_ADDR(PORTB), PB0

    ;; Configuro los leds de salida (2,3,4)
    ldi r17, 0x1C
    out _SFR_IO_ADDR(DDRD), r17
    
    ;; Valor inicial a mostrar, desplazo para salvar RX/TX
    ldi r16,0x01
    lsl r16
    lsl r16

    ldi r20,0x01                ; Estado del botón (1: reposo, 0: pulsado)
    clr  r21                    ; Número a mostrar

    ;; Configuro el Timer0 en modo normal con preescaler 64 para
    ;; contar ticks y sacar de ahí el número aleatorio a mostrar en
    ;; cada pulsación: 
    ;; Modo Normal (WGM01:00 = 0), preescaler 64 (CS01 | CS00)
    clr  r18
    out  _SFR_IO_ADDR(TCCR0A), r18

    ldi  r18, (1 << CS01) | (1 << CS00)
    out  _SFR_IO_ADDR(TCCR0B), r18

bucle:  
    in  r19,_SFR_IO_ADDR(PINB)          ; Leo todo PORTB y aislo el botón
    andi r19,0x01                       

    cp r19,r20                ; Si estado no cambia salto a bucle y sigo esperando
    breq bucle

    mov r20,r19               ; Si estado cambia, guardo el nuevo estado
    cpi r19,0x00              ; Si nuevo estado es distino de 0(pulsado) no hago nada.
    brne bucle  

    ;; Si estoy aqui es porque el estado del botón ha cambiado y
    ;; además, ha cambiado de 1 a 0, (de «no pulsado» a «pulsado»)

    rcall pulsado
    rjmp bucle



pulsado:    
    ;;  Configuro el timer1 para meter retardo al botón con TOP para
    ;;    200 ms @ 16 MHz / 1024: 
    ;;      f_tick = 16000000 x 0,2 / 1024 = 3125 ticks 
    ;;      OCR1A = 3125 - 1 = 3124
    ldi r17, hi8(3124)
    sts OCR1AH, r17
    ldi r17, lo8(3124)
    sts OCR1AL, r17

    ldi r17, 0
    sts TCNT1H, r17
    sts TCNT1L, r17

    ldi r17, 0
    sts TCCR1A, r17
    ldi r17, (1 << WGM12) | (1 << CS12) | (1 << CS10)
    sts TCCR1B, r17
    
    ;; Saco el número del timer0 y quito los dos bits más bajos y luego
    ;; limpio aplicando la máscara 0x07. Antes de mandarlo al puerto
    ;; vuelvo a desplazar hacia la izquierda para salvar RX/TX
    in   r16, _SFR_IO_ADDR(TCNT0)
    lsr  r16
    lsr  r16
    andi r16, 0x07                  
    lsl  r16
    lsl  r16
    andi r16, 0x1C  
    out _SFR_IO_ADDR(PORTD),r16 


espera:                         ;Bucle de retardo
    in  r16, _SFR_IO_ADDR(TIFR1)  
    sbrs r16, OCF1A
    rjmp espera
    ldi r16, (1 << OCF1A)    ; Limpiar OCF1A escribiendo 1 lógico
    out _SFR_IO_ADDR(TIFR1), r16

    ret
