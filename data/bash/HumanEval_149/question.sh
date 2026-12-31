# Usage: sorted_list_sum [WORD...]
#
# Delete the words that have an odd length (in characters) from the arguments,
# and print the remaining words in sorted order, each one followed by a newline.
#
# The words are always strings, never numbers, and they may contain duplicates,
# which are kept. The order is ascending by the length of each word. Words of
# the same length are sorted alphabetically (in the order of the C.UTF-8
# locale). An empty word has an even length, so it is kept, and it gives an
# empty line. If no word remains, print nothing.
#
# Examples:
#   $ sorted_list_sum aa a aaa
#   aa
#   $ sorted_list_sum ab a aaa cd
#   ab
#   cd
sorted_list_sum() {
  echo "not implemented" >&2; return 1
}
