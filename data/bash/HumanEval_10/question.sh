# Usage: make_palindrome STRING
#
# Find the shortest palindrome that begins with STRING, and write it to
# stdout, followed by a newline.
#
# The algorithm idea is simple:
# - Find the longest suffix of STRING that is a palindrome.
# - Append to the end of STRING the reverse of the prefix that comes before
#   that palindromic suffix.
#
# STRING may be empty, and its characters are those of the current locale
# (UTF-8).
#
# Examples:
#   $ make_palindrome ''
#
#   $ make_palindrome 'cat'
#   catac
#   $ make_palindrome 'cata'
#   catac
make_palindrome() {
  echo "not implemented" >&2; return 1
}
