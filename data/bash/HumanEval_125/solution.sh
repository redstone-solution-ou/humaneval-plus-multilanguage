# Usage: split_words TXT
#
# Split the string TXT into words, and write them to stdout, one per line:
#   - If TXT contains whitespace, split it on whitespace.
#   - Otherwise, if TXT contains a comma, split it on commas.
#   - Otherwise, write a single number instead: how many characters of TXT are
#     lower-case letters with an odd position in the alphabet, where a is 0,
#     b is 1, ... z is 25.
#
# The exit status is 0.
#
# Examples:
#   split_words "Hello world!"   # prints the lines: Hello, world!
#   split_words "Hello,world!"   # prints the lines: Hello, world!
#   split_words "abcdef"         # prints 3
split_words() {
  local txt=$1 odd
  local -a words=()

  if [[ $txt == *[$' \t\n\r']* || $txt == *,* ]]; then
    if [[ $txt == *[$' \t\n\r']* ]]; then
      # Make every separator a plain space, so that read sees a single line.
      # Commas stay in the words.
      txt=${txt//[[:space:]]/ }
    else
      # No whitespace: the commas are the separators. As with whitespace, a
      # run of separators counts as one, and no empty word is written.
      txt=${txt//,/ }
    fi
    IFS=' ' read -r -a words <<<"$txt"
    if (( ${#words[@]} > 0 )); then
      printf '%s\n' "${words[@]}"
    fi
    return 0
  fi

  odd=${txt//[^bdfhjlnprtvxz]/}
  printf '%d\n' "${#odd}"
  return 0
}
