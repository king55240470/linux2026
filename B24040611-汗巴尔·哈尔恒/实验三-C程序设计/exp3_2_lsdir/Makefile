CC = gcc
CFLAGS = -Wall -g

all: lsdir

lsdir: lsdir.o
	$(CC) $(CFLAGS) -o lsdir lsdir.o

lsdir.o: lsdir.c
	$(CC) $(CFLAGS) -c lsdir.c -o lsdir.o

clean:
	rm -f lsdir.o lsdir

.PHONY: all clean
