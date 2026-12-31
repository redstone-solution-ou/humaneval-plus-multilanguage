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
  local brackets=$1
  local -i depth=0 i
  for ((i = 0; i < ${#brackets}; i++)); do
    case ${brackets:i:1} in
      '<') depth+=1 ;;
      '>')
        depth+=-1
        if ((depth < 0)); then
          return 1
        fi
        ;;
    esac
  done
  ((depth == 0))
}
