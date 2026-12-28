CC = gcc
CFLAGS = -Wall -g

all: cat

cat: cat.o
	$(CC) $(CFLAGS) -o cat cat.o

cat.o: cat.c
	$(CC) $(CFLAGS) -c cat.c -o cat.o

clean:
	rm -f cat.o cat

.PHONY: all clean
