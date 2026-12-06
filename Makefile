CC ?= cc
CFLAGS ?= -O2

.PHONY: all clean test test-boot-progress

all: onekvm-machine-nanokvm-i2c-probe

onekvm-machine-nanokvm-i2c-probe: src/onekvm-machine-nanokvm-detect.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) $< -o $@

test: test-boot-progress

test-boot-progress:
	sh tests/boot-progress-test.sh

clean:
	$(RM) onekvm-machine-nanokvm-i2c-probe
