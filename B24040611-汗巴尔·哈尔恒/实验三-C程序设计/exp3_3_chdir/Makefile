CC = gcc
CFLAGS = -Wall -g

all: chdir

chdir: chdir.o
	$(CC) $(CFLAGS) -o chdir chdir.o

chdir.o: chdir.c
	$(CC) $(CFLAGS) -c chdir.c -o chdir.o

clean:
	rm -f chdir.o chdir

.PHONY: all clean
