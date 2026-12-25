CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -Wpedantic -O2
TARGET  = readfile
OBJECT  = readfile.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJECT)
	$(CC) $(OBJECT) -o $(TARGET)

$(OBJECT): readfile.c
	$(CC) $(CFLAGS) -c -o $(OBJECT) readfile.c

clean:
	rm -f $(OBJECT) $(TARGET)
