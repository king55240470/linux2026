CC = gcc
CFLAGS ?= -std=c11 -Wall -Wextra -Werror -pedantic -O2
PROGRAMS := show_text list_files change_dir

.PHONY: all clean
all: $(PROGRAMS)

$(PROGRAMS): %: %.o
	$(CC) $(LDFLAGS) -o $@ $< $(LDLIBS)

%.o: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

clean:
	$(RM) $(PROGRAMS:=.o)
