# Usage: string_sequence N
#
# Print the integers from 0 up to N inclusive, on one line, separated by
# single spaces.
#
# Arguments:
#   N  a non-negative integer
# Outputs:
#   the space-delimited sequence, to stdout
#
# Examples:
#   $ string_sequence 0
#   0
#   $ string_sequence 5
#   0 1 2 3 4 5
string_sequence() {
  local n=$1 i out=0
  for ((i = 1; i <= n; i++)); do
    out+=" $i"
  done
  printf '%s\n' "$out"
}
