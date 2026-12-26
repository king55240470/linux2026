CC = gcc
CFLAGS = -Wall -Wextra

listdir: listdir.o
	$(CC) -o $@ $^

listdir.o: listdir.c
	$(CC) $(CFLAGS) -c $< -o $@

.PHONY: clean
clean:
	rm -f listdir.o
