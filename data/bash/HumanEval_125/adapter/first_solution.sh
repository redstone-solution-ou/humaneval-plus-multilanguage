# Usage: split_words TXT
#
# Split the string TXT into words, and write them to stdout, one per line:
#   - If TXT contains a space, split it on whitespace (spaces, tabs,
#     newlines, ...). Commas stay in the words.
#   - Otherwise, if TXT contains a comma, split it on commas, and also on any
#     other whitespace that it contains.
#   - Otherwise, write a single number instead: how many characters of TXT are
#     lower-case letters with an odd position in the alphabet, where a is 0,
#     b is 1, ... z is 25.
#
# A run of separators counts as one, and separators at the start or the end of
# TXT are ignored, so no empty word is written. If TXT has separators but no
# words, write nothing. The exit status is 0.
#
# Examples:
#   split_words "Hello world!"   # prints the lines: Hello, world!
#   split_words "Hello,world!"   # prints the lines: Hello, world!
#   split_words "abcdef"         # prints 3
split_words() {
  local txt=$1 odd
  local -a words=()

  if [[ $txt != *' '* ]]; then
    if [[ $txt != *,* ]]; then
      odd=${txt//[^bdfhjlnprtvxz]/}
      printf '%d\n' "${#odd}"
      return 0
    fi
    txt=${txt//,/ }
  fi

  # Make every separator a plain space, so that read sees a single line.
  txt=${txt//[[:space:]]/ }
  IFS=' ' read -r -a words <<<"$txt"
  if (( ${#words[@]} > 0 )); then
    printf '%s\n' "${words[@]}"
  fi
  return 0
}
