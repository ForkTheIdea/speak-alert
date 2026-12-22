#!/bin/sh
# Speak a short message on macOS. Accept one quoted sentence or plain text on stdin.
set -eu

if [ ! -x /usr/bin/say ]; then
  echo "This example needs the macOS say command." >&2
  exit 1
fi

output=''
if [ "${1-}" = '-o' ]; then
  if [ -z "${2-}" ]; then
    echo "Choose a new output file, e.g. -o example.aiff" >&2
    exit 2
  fi
  output=$2
  if [ -e "$output" ] || [ -L "$output" ]; then
    echo "That file already exists. Choose a new name." >&2
    exit 2
  fi
  shift 2
fi

case $# in
  0)
    if [ -t 0 ]; then
      printf 'What should your Mac say? ' >&2
      IFS= read -r message || exit 1
    else
      message=$(cat)
    fi
    ;;
  1) message=$1 ;;
  *)
    echo 'Usage: sh speak-alert.sh [-o example.aiff] ["message"]' >&2
    exit 2
    ;;
esac

case $message in
  *[![:space:]]*) ;;
  *) echo "Please supply some text to speak." >&2; exit 2 ;;
esac

# Pass the message as data, even if it starts with a dash or contains shell syntax.
if [ -n "$output" ]; then
  printf '%s\n' "$message" | /usr/bin/say -o "$output" -f -
else
  printf '%s\n' "$message" | /usr/bin/say -f -
fi
