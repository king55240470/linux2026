# 实验三总控 Makefile：分别进入三个子目录执行 make
DIRS = 01-show-file 02-list-dir 03-chdir

all:
	@for d in $(DIRS); do \
		echo "==== $$d ===="; \
		$(MAKE) -C $$d || exit 1; \
	done

clean:
	@for d in $(DIRS); do \
		echo "==== $$d clean ===="; \
		$(MAKE) -C $$d clean || exit 1; \
	done

.PHONY: all clean
