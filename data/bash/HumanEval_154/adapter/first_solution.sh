# Usage: cycpattern_check A B
#
# Succeeds if the word B, or any of its rotations, is a substring of the
# word A.
#
# Arguments:
#   A  the word to search in
#   B  the word whose rotations are searched for
# Exit status: 0 if B or one of its rotations occurs in A, 1 otherwise.
# Prints nothing to stdout.
#
# Examples:
#   cycpattern_check "abcd" "abd"      # exit status 1
#   cycpattern_check "hello" "ell"     # exit status 0
#   cycpattern_check "whassup" "psus"  # exit status 1
#   cycpattern_check "abab" "baa"      # exit status 0
#   cycpattern_check "efef" "eeff"     # exit status 1
#   cycpattern_check "himenss" "simen" # exit status 0
cycpattern_check() {
  local a=$1 b=$2
  local n=${#b} i rotation

  # The empty word is a substring of every word.
  if (( n == 0 )); then
    return 0
  fi
  if (( n > ${#a} )); then
    return 1
  fi

  for (( i = 0; i < n; i++ )); do
    rotation=${b:i}${b:0:i}
    if [[ $a == *"$rotation"* ]]; then
      return 0
    fi
  done
  return 1
}
