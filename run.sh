#!/usr/bin/env bash

filename=$1

if [[ -z $filename ]]; then
    read -ra asm_files <<<"$(ls -t ./*.s)"
    filename=${asm_files[0]}
    echo >&2 "$filename"
    echo >&2
fi

if gcc "$filename" -nostdlib -ggdb; then
    shift 1
    ./a.out "$@"
    printf >&2 '\nExit Code: %d\n' "$?"
else
    echo >&2 "Error compiling $filename"
fi
