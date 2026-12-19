MCU      := atmega328p
AVR_BIN  := $(shell find $(HOME)/.arduino15/packages/arduino/tools/avr-gcc -name avr-gcc -type f 2>/dev/null | head -n 1 | xargs -r dirname)

CC       := $(if $(AVR_BIN),$(AVR_BIN)/avr-gcc,avr-gcc)
OBJCOPY  := $(if $(AVR_BIN),$(AVR_BIN)/avr-objcopy,avr-objcopy)
OBJDUMP  := $(if $(AVR_BIN),$(AVR_BIN)/avr-objdump,avr-objdump)

ASFLAGS  := -mmcu=$(MCU) -nostdlib -x assembler-with-cpp

SRCS     := $(wildcard *.S)
HEXES    := $(SRCS:.S=.hex)
ELFS     := $(SRCS:.S=.elf)
LSTS     := $(SRCS:.S=.lst)

.PHONY: all lst clean info

all: $(HEXES)

%.elf: %.S
	$(CC) $(ASFLAGS) $< -o $@

%.hex: %.elf
	$(OBJCOPY) -O ihex -R .eeprom $< $@

lst: $(LSTS)

%.lst: %.elf
	$(OBJDUMP) -d -m avr $< > $@

info:
	@echo "CC      = $(CC)"
	@echo "SRCS    = $(SRCS)"
	@echo "HEXES   = $(HEXES)"

clean:
	rm -f $(HEXES) $(ELFS) $(LSTS)
