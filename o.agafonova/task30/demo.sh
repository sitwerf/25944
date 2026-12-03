#!/usr/bin/env bash

set -eu

cd -- "$(dirname -- "$0")"

demo_dir=$(mktemp -d /tmp/task30-demo.XXXXXXXX)
socket_path=$demo_dir/socket
server_pid=

cleanup()
{
    if [[ -n $server_pid ]]; then
        kill -TERM "$server_pid" 2>/dev/null || :
        wait "$server_pid" 2>/dev/null || :
    fi
    rm -f "$socket_path"
    rmdir "$demo_dir"
}

trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP

printf '%s\n' 'Задача 30: сервер и один клиент запущены в этом терминале.'

./server "$socket_path" &
server_pid=$!

./client --demo "$socket_path" </dev/null
wait "$server_pid"
server_pid=
