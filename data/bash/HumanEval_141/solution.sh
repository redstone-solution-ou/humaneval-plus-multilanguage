#!/usr/bin/env bash

# Usage: file_name_check FILE_NAME
#
# Checks whether the string FILE_NAME is a valid file name.
# Writes "Yes" to stdout if the name is valid, and "No" otherwise.
#
# A file name is valid if and only if all the following conditions are met:
# - There are no more than three digits ('0'-'9') in the file name.
# - The file name contains exactly one dot '.'.
# - The substring before the dot is not empty, and it starts with a letter
#   of the Latin alphabet ('a'-'z' and 'A'-'Z').
# - The substring after the dot is one of these: txt, exe, dll.
#
# FILE_NAME is UTF-8 text and may contain non-ASCII characters. A character is
# a Unicode code point, not a byte (the locale is C.UTF-8).
#
# Examples:
#   file_name_check "example.txt"    # prints: Yes
#   file_name_check "1example.dll"   # prints: No (the name should start with a Latin letter)
file_name_check() {
  local name=$1
  local digits=${name//[!0123456789]/}
  local dots=${name//[!.]/}
  local ext=${name#*.}
  local letters=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ
  local first=${name:0:1}

  # Only the ASCII letters a-z and A-Z are letters of the Latin alphabet here.
  if (( ${#digits} <= 3 && ${#dots} == 1 )) &&
     [[ -n $first && $first != . && $letters == *"$first"* ]] &&
     [[ $ext == txt || $ext == exe || $ext == dll ]]; then
    echo "Yes"
  else
    echo "No"
  fi
}
