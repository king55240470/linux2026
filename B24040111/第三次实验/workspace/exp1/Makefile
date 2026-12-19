CC := gcc
CFLAGS := -Wall -Wextra -g

TARGET := show_file
OBJS := show_file.o

.PHONY: all clean distclean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

show_file.o: show_file.c
	$(CC) $(CFLAGS) -c show_file.c -o show_file.o

clean:
	rm -f $(OBJS)

distclean:
	rm -f $(OBJS) $(TARGET)
