#!/usr/bin/env bash

# Usage: string_to_md5 TEXT
#
# Given a string TEXT, print its md5 hash as a string of 32 lowercase
# hexadecimal digits, followed by a newline. The hash is that of the bytes
# of TEXT alone, with no newline added.
# If TEXT is an empty string, print nothing.
# The exit status is 0 in both cases.
#
# Example:
#   $ string_to_md5 'Hello world'
#   3e25960a79dbc69b674cd4ec67a72c62
string_to_md5() {
  local text=$1 sum
  if [[ -z $text ]]; then
    return 0
  fi
  sum=$(printf '%s' "$text" | md5sum) || return
  printf '%s\n' "${sum%% *}"
}
