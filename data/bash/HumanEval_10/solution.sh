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
  local s=$1 rev='' i
  local n=${#s}

  for ((i = n - 1; i >= 0; i--)); do
    rev+=${s:i:1}
  done

  # The first n-i characters of rev are the reverse of the suffix at i, and
  # the other characters of rev are the reverse of the prefix before it.
  i=0
  while [[ "${s:i}" != "${rev:0:n-i}" ]]; do
    i=$((i + 1))
  done

  printf '%s\n' "$s${rev:n-i}"
}
