CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -O2

all: filecat listdir chdir

filecat: filecat.o
	$(CC) $(CFLAGS) -o $@ $<

listdir: listdir.o
	$(CC) $(CFLAGS) -o $@ $<

chdir: chdir.o
	$(CC) $(CFLAGS) -o $@ $<

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.o filecat listdir chdir

.PHONY: all clean
