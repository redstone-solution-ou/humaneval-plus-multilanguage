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
  echo "not implemented" >&2; return 1
}
