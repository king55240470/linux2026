CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Wpedantic -O2
PROGRAMS = show list change
OBJECTS = $(PROGRAMS:=.o)

.PHONY: all clean distclean
all: $(PROGRAMS)

$(PROGRAMS): %: %.o
	$(CC) $(LDFLAGS) $< -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	$(RM) $(OBJECTS)

distclean: clean
	$(RM) $(PROGRAMS)
