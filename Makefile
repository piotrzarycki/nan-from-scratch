AS = nasm
CC = gcc
LD = ld

ASFLAGS = -f bin
CFLAGS = -Wall -Wextra -O2 -msse2
ASMCFLAGS = -masm=intel

BOOT_SOURCES = boot.asm boot32.asm
C_SOURCES = nan.c nan_asm.c

BOOT_BINS = $(BOOT_SOURCES:.asm=.bin)
C_EXES = $(C_SOURCES:.c=)
ASM_OBJS = test.o

.PHONY: all
all: bootloaders c_programs

.PHONY: bootloaders
bootloaders: $(BOOT_BINS)

%.bin: %.asm
	@echo "Assembling $< -> $@"
	$(AS) $(ASFLAGS) $< -o $@

.PHONY: c_programs
c_programs: $(C_EXES)

nan: nan.c
	@echo "Compiling $< -> $@"
	$(CC) $(CFLAGS) $< -o $@ -lm

nan_asm: nan_asm.c
	@echo "Compiling $< -> $@"
	$(CC) $(CFLAGS) $(ASMCFLAGS) $< -o $@

test.o: test.s
	@echo "Assembling $< -> $@"
	$(CC) -c $< -o $@

.PHONY: run-boot32
run-boot32: boot32.bin
	@echo "Running boot32.bin in QEMU..."
	qemu-system-x86_64 -drive format=raw,file=boot32.bin -nographic

.PHONY: run-nan
run-nan: nan
	@echo "Running nan..."
	./nan

.PHONY: run-nan-asm
run-nan-asm: nan_asm
	@echo "Running nan_asm..."
	./nan_asm

.PHONY: test
test: c_programs
	@echo "\n=== Testing nan ==="
	./nan
	@echo "\n=== Testing nan_asm ==="
	./nan_asm

.PHONY: clean
clean:
	@echo "Cleaning up..."
	rm -f $(BOOT_BINS) $(C_EXES) $(ASM_OBJS)
	rm -f *.o

.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all          - Build everything (default)"
	@echo "  bootloaders  - Build bootloader binaries"
	@echo "  c_programs   - Build C programs"
	@echo "  run-boot32   - Run boot32.bin in QEMU"
	@echo "  run-nan      - Run nan program"
	@echo "  run-nan-asm  - Run nan_asm program"
	@echo "  test         - Run all C programs"
	@echo "  clean        - Remove all generated files"
	@echo "  help         - Show this help message"

# Phony targets
.PHONY: all bootloaders c_programs clean help test
