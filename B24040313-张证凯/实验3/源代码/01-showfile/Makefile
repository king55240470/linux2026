CC = gcc
CFLAGS = -Wall -Wextra

showfile: showfile.o
	$(CC) -o $@ $^

showfile.o: showfile.c
	$(CC) $(CFLAGS) -c $< -o $@

.PHONY: clean
clean:
	rm -f showfile.o
