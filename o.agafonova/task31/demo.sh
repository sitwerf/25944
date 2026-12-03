#!/usr/bin/env bash

set -eu

cd -- "$(dirname -- "$0")"

demo_dir=$(mktemp -d /tmp/task31-demo.XXXXXXXX)
socket_path=$demo_dir/socket
server_pid=
client_a_pid=
client_b_pid=

cleanup()
{
    for pid in "$client_a_pid" "$client_b_pid" "$server_pid"; do
        if [[ -n $pid ]]; then
            kill -TERM "$pid" 2>/dev/null || :
            wait "$pid" 2>/dev/null || :
        fi
    done
    rm -f "$socket_path"
    rmdir "$demo_dir"
}

trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP

printf '%s\n' 'Задача 31: сервер и два poll-клиента запущены в этом терминале.'

./server --demo "$socket_path" &
server_pid=$!

./client --file demo_a.txt "$socket_path" 140 0 &
client_a_pid=$!

./client --file demo_b.txt "$socket_path" 170 60 &
client_b_pid=$!

wait "$client_a_pid"
client_a_pid=
wait "$client_b_pid"
client_b_pid=
wait "$server_pid"
server_pid=
