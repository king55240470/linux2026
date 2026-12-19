CC := gcc
CFLAGS := -Wall -Wextra -g

TARGET := change_dir
OBJS := change_dir.o

.PHONY: all clean distclean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

change_dir.o: change_dir.c
	$(CC) $(CFLAGS) -c change_dir.c -o change_dir.o

clean:
	rm -f $(OBJS)

distclean:
	rm -f $(OBJS) $(TARGET)
