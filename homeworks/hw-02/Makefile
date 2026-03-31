CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -Wpedantic -Werror -O2 -ggdb

.PHONY: all clean test

all: fpmul

fpmul: fpmul.c
	$(CC) $(CFLAGS) fpmul.c -o fpmul

test: fpmul
	./fpmul < case_input.txt > /tmp/fpmul.out
	diff -u case_output.txt /tmp/fpmul.out
