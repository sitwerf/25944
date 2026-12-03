CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Wpedantic -g
SOCKET_LIBS = `if [ "$$(uname -s)" = SunOS ]; then printf '%s' '-lsocket -lnsl'; fi`
AIO_LIBS = `case "$$(uname -s)" in SunOS|Linux) printf '%s' '-lrt';; esac`

.PHONY: all run demo clean

all: server client client1 client2

server: server.c socket_io.h
	@$(CC) $(CFLAGS) server.c -o $@ -pthread $(SOCKET_LIBS) $(AIO_LIBS)

client: client.c socket_io.h terminal_input.h
	@$(CC) $(CFLAGS) client.c -o $@ $(SOCKET_LIBS)

client1 client2: client
	@cp client $@

run: all
	@./demo.sh

demo: run

clean:
	@rm -f server client client1 client2 task32.sock
