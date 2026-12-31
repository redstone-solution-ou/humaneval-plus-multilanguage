# Succeeds if the integer $1 is a prime number.
_is_prime() {
  local n=$1 i
  (( n >= 2 )) || return 1
  for (( i = 2; i * i <= n; i++ )); do
    (( n % i != 0 )) || return 1
  done
  return 0
}

# Usage: words_in_sentence SENTENCE
#
# SENTENCE is a string that contains some words separated by a space.
# Write to stdout a string that contains the words from the original
# sentence whose lengths are prime numbers, separated by a space. The order
# of the words in the new string is the same as in the original one.
#
# Example 1:
#   $ words_in_sentence "This is a test"
#   is
#
# Example 2:
#   $ words_in_sentence "lets go for swimming"
#   go for
#
# Constraints:
#   * 1 <= length of SENTENCE <= 100
#   * SENTENCE contains only letters and spaces
words_in_sentence() {
  local IFS=$' \t\n'
  local -a words=() kept=()
  local word
  read -r -d '' -a words <<< "$1"
  for word in "${words[@]}"; do
    if _is_prime "${#word}"; then
      kept+=("$word")
    fi
  done
  IFS=' '
  printf '%s\n' "${kept[*]}"
}
