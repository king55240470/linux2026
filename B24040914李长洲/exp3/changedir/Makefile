CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -Wpedantic -O2
TARGET  = changedir
OBJECT  = changedir.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJECT)
	$(CC) $(OBJECT) -o $(TARGET)

$(OBJECT): changedir.c
	$(CC) $(CFLAGS) -c -o $(OBJECT) changedir.c

clean:
	rm -f $(OBJECT) $(TARGET)
