# Usage: same_chars S0 S1
#
# Check if two words have the same characters. The number of times that a
# character occurs, and the order of the characters, do not matter.
#
# Arguments:
#   S0, S1  the two words to compare (each is one argument)
# Returns:
#   exit status 0 (true) if the words have the same characters,
#   exit status 1 (false) if not. Writes nothing to stdout.
#
# Examples:
#   $ same_chars 'eabcdzzzz' 'dddzzzzzzzddeddabc' && echo true || echo false
#   true
#   $ same_chars 'abcd' 'dddddddabc' && echo true || echo false
#   true
#   $ same_chars 'dddddddabc' 'abcd' && echo true || echo false
#   true
#   $ same_chars 'eabcd' 'dddddddabc' && echo true || echo false
#   false
#   $ same_chars 'abcd' 'dddddddabce' && echo true || echo false
#   false
#   $ same_chars 'eabcdzzzz' 'dddzzzzzzzddddabc' && echo true || echo false
#   false
same_chars() {
  local s0=$1 s1=$2 i
  for ((i = 0; i < ${#s0}; i++)); do
    [[ $s1 == *"${s0:i:1}"* ]] || return 1
  done
  for ((i = 0; i < ${#s1}; i++)); do
    [[ $s0 == *"${s1:i:1}"* ]] || return 1
  done
  return 0
}
