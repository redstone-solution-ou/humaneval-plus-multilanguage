# Usage: correct_bracketing BRACKETS
#
# BRACKETS is a string of "<" and ">".
# Succeeds (exit status 0) if every opening bracket has a corresponding
# closing bracket, and returns exit status 1 otherwise. Prints nothing.
#
# Examples:
#   correct_bracketing "<"        # exit status 1
#   correct_bracketing "<>"       # exit status 0
#   correct_bracketing "<<><>>"   # exit status 0
#   correct_bracketing "><<>"     # exit status 1
correct_bracketing() {
  echo "not implemented" >&2; return 1
}
