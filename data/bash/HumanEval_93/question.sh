#!/usr/bin/env bash

# Usage: encode MESSAGE
#
# Encodes MESSAGE in such a way that it swaps the case of all letters and
# replaces all vowels in the message with the letter that appears 2 places
# ahead of that vowel in the English alphabet.
# Assume only letters (spaces, as in the second example, stay unchanged).
#
# Writes the encoded message to stdout, followed by a newline.
#
# Examples:
#   $ encode 'test'
#   TGST
#   $ encode 'This is a message'
#   tHKS KS C MGSSCGG
encode() {
  echo "not implemented" >&2; return 1
}
