CC = gcc
CFLAGS = -Wall -Wextra

changedir: changedir.o
	$(CC) -o $@ $^

changedir.o: changedir.c
	$(CC) $(CFLAGS) -c $< -o $@

.PHONY: clean
clean:
	rm -f changedir.o
