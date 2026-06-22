CC ?= gcc
UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S),Darwin)
LIBOMP_PREFIX ?= /opt/homebrew/opt/libomp
OPENMP_FLAGS = -Xpreprocessor -fopenmp -I$(LIBOMP_PREFIX)/include
OPENMP_LIBS = -L$(LIBOMP_PREFIX)/lib -lomp
else
OPENMP_FLAGS = -fopenmp
OPENMP_LIBS =
endif

CFLAGS = -Wall -Wextra -std=gnu11 $(OPENMP_FLAGS)
LDLIBS = $(OPENMP_LIBS) -lm
EXECUTABLES = hello matmul pi mergesort

all: $(EXECUTABLES)

% : %.o
	$(CC) $(CFLAGS) $< $(LDLIBS) -o $@

%.o : %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	$(RM) $(EXECUTABLES) *.o

.PHONY: all clean
