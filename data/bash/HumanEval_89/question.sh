# Encrypt a string by rotating the alphabet.
#
# Each lowercase letter (a-z) is shifted forward by two multiplied by two
# places, wrapping around from z to a. Every other character is left unchanged.
#
# Usage: encrypt STRING
# Writes the encrypted string to stdout, followed by a newline.
#
# Examples:
#   encrypt 'hi'         # prints: lm
#   encrypt 'asdfghjkl'  # prints: ewhjklnop
#   encrypt 'gf'         # prints: kj
#   encrypt 'et'         # prints: ix
encrypt() {
  echo "not implemented" >&2; return 1
}
