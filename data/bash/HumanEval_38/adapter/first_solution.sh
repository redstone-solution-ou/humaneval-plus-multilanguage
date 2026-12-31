#!/usr/bin/env bash

# Usage: encode_cyclic STRING
# Writes to stdout STRING encoded by cycling groups of three characters,
# followed by a newline.
encode_cyclic() {
  local s=$1 out='' group i
  # Split the string into groups, each of length 3.
  for ((i = 0; i < ${#s}; i += 3)); do
    group=${s:i:3}
    # Cycle the characters of the group, unless it has fewer than 3.
    if ((${#group} == 3)); then
      group=${group:1}${group:0:1}
    fi
    out+=$group
  done
  printf '%s\n' "$out"
}

# Usage: decode_cyclic STRING
# Takes as its argument a STRING encoded with the encode_cyclic function.
# Writes the decoded string to stdout, followed by a newline.
decode_cyclic() {
  local s=$1 out='' group i
  for ((i = 0; i < ${#s}; i += 3)); do
    group=${s:i:3}
    # Move the last character of a full group back to its front.
    if ((${#group} == 3)); then
      group=${group:2}${group:0:2}
    fi
    out+=$group
  done
  printf '%s\n' "$out"
}
