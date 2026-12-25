CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -Wpedantic -O2
TARGET  = listdir
OBJECT  = listdir.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJECT)
	$(CC) $(OBJECT) -o $(TARGET)

$(OBJECT): listdir.c
	$(CC) $(CFLAGS) -c -o $(OBJECT) listdir.c

clean:
	rm -f $(OBJECT) $(TARGET)
