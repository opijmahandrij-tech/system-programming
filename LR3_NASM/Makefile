CC = gcc
CFLAGS = -Wall -Wextra -Wpedantic -std=c11 -O0
all: build/group build/surname build/fibonacci_c build/fibonacci_asm build/fibonacci_original build/fibonacci_original.s
build:
	mkdir -p build
build/%.o: %.asm | build
	nasm -f elf64 -g -F dwarf $< -o $@
build/group: build/group.o
	ld $< -o $@
build/surname: build/surname.o
	ld $< -o $@
build/fibonacci_c: fibonacci.c | build
	$(CC) $(CFLAGS) $< -o $@
build/fibonacci_original: fibonacci_original.c | build
	$(CC) $(CFLAGS) $< -o $@
build/fibonacci_original.s: fibonacci_original.c | build
	$(CC) $(CFLAGS) -S -masm=intel $< -o $@
build/fibonacci_asm: build/fibonacci.o
	$(CC) -no-pie $< -o $@
clean:
	rm -rf build
.PHONY: all clean
