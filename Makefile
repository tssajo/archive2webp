# Builds archive2webp against the shared libs
# libiqa, libsmallfry, libwebp and mozjpeg (see README.md).
CC ?= gcc
CFLAGS += -std=c99 -Wall -O3
LDFLAGS += -lm
PREFIX ?= /usr/local

UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S),Linux)
	# Linux (e.g. Ubuntu)
	MOZJPEG_PREFIX ?= /opt/mozjpeg
	CFLAGS += -I$(MOZJPEG_PREFIX)/include

	ifneq ("$(wildcard $(MOZJPEG_PREFIX)/lib64/libjpeg.a)","")
		LIBJPEG = $(MOZJPEG_PREFIX)/lib64/libjpeg.a
	else
		LIBJPEG = $(MOZJPEG_PREFIX)/lib/libjpeg.a
	endif
else ifeq ($(UNAME_S),Darwin)
	# Mac OS X
	MOZJPEG_PREFIX ?= /usr/local/opt/mozjpeg
	LIBJPEG = $(MOZJPEG_PREFIX)/lib/libjpeg.a
	CFLAGS += -I$(MOZJPEG_PREFIX)/include
else ifeq ($(UNAME_S),FreeBSD)
	# FreeBSD
	LIBJPEG = $(PREFIX)/lib/mozjpeg/libjpeg.so
	CFLAGS += -I$(PREFIX)/include/mozjpeg
else
	# Other: sibling mozjpeg checkout
	LIBJPEG = ../mozjpeg/libjpeg.a
	CFLAGS += -I../mozjpeg
endif

LIBS = -liqa -lsmallfry

all: archive2webp

archive2webp: archive2webp.c src/util.o src/edit.o
	$(CC) $(CFLAGS) -o $@ $^ $(LIBJPEG) -lwebp -lsharpyuv $(LIBS) $(LDFLAGS)

%.o: %.c %.h
	$(CC) $(CFLAGS) -c -o $@ $<

install: all
	mkdir -p $(PREFIX)/bin
	cp archive2webp $(PREFIX)/bin/

clean:
	$(RM) archive2webp src/*.o

.PHONY: install clean
