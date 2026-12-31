# Usage: select_words S N
#
# Given a string S and a natural number N, print all the words of S that
# contain exactly N consonants, in the order in which they appear in S.
# The words are written to stdout, one per line. If no word matches, or if S is
# empty, nothing is printed. The exit status is 0 in every case.
#
# Note: you may assume that S contains only letters and spaces.
#
# Examples:
#   select_words "Mary had a little lamb" 4    # prints: little
#   select_words "Mary had a little lamb" 3    # prints: Mary, lamb (one per line)
#   select_words "simple white space" 2        # prints nothing
#   select_words "Hello world" 4               # prints: world
#   select_words "Uncle sam" 3                 # prints: Uncle
select_words() {
  local s=$1 n=$2
  local IFS=$' \t\n'
  local -a words=()
  local word consonants

  # read returns non-zero at the end of the input: this is expected here.
  read -r -d '' -a words <<< "$s"

  for word in "${words[@]}"; do
    consonants=${word//[aeiouAEIOU]/}
    if [[ ${#consonants} -eq $n ]]; then
      printf '%s\n' "$word"
    fi
  done
  return 0
}
