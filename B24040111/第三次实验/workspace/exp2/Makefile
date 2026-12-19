CC := gcc
CFLAGS := -Wall -Wextra -g

TARGET := list_dir
OBJS := list_dir.o

.PHONY: all clean distclean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

list_dir.o: list_dir.c
	$(CC) $(CFLAGS) -c list_dir.c -o list_dir.o

clean:
	rm -f $(OBJS)

distclean:
	rm -f $(OBJS) $(TARGET)
