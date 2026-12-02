.include "m32def.inc"

.def tempL = r16        ; Low byte of ADC value
.def tempH = r17        ; High byte of ADC value
.def tempC = r18        ; Temperature in °C
.def eepromAddr = r19   ; EEPROM address

; --- Initialization (simplified) ---
ldi r20, 0xFF
out DDRB, r20         ; LCD PORT as output
ldi r20, 0x00
out DDRA, r20         ; ADC input
out PORTA, r20

; Call lcd_init, adc_init, i2c_init
rcall lcd_init
rcall adc_init
rcall i2c_init

clr eepromAddr        ; EEPROM address = 0

main_loop:
	; --- ADC Read Channel 0 ---
	rcall adc_read_channel_0
	; ADC result in tempH:tempL

	; --- Calculate Temp in C ---
	; Simplified fixed-point approx:
	; tempC = (adc_val * 500) / 1024

	movw r24, tempL         ; Move ADC result to r25:r24
	ldi r22, low(500)
	ldi r23, high(500)
	rcall mul16             ; r25:r24 = r25:r24 * 500

	ldi r22, low(1024)
	ldi r23, high(1024)
	rcall div16             ; r25:r24 = result / 1024
	mov tempC, r24

	; --- EEPROM Write ---
	mov r24, eepromAddr
	mov r25, tempC
	rcall eeprom_write

	; --- Increment EEPROM Addr ---
	inc eepromAddr

	; Wrap at 256
	cpi eepromAddr, 0
	breq reset_addr
	rjmp after_addr_check

reset_addr:
	clr eepromAddr

after_addr_check:
	; --- Delay 1000ms ---
	rcall delay_1s

	rjmp main_loop