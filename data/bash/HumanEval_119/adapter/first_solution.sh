# Succeeds if all the parentheses of the string $1 are balanced.
_is_balanced() {
  local s=$1
  local -i depth=0 i
  for (( i = 0; i < ${#s}; i++ )); do
    if [[ ${s:i:1} == '(' ]]; then
      depth+=1
    else
      depth+=-1
    fi
    if (( depth < 0 )); then
      return 1
    fi
  done
  (( depth == 0 ))
}

# Usage: match_parens STR1 STR2
#
# You are given two strings as arguments. Both strings consist of open
# parentheses '(' or close parentheses ')' only.
# Your job is to check if it is possible to concatenate the two strings in
# some order, so that the resulting string is good.
# A string S is considered to be good if and only if all parentheses in S
# are balanced. For example: the string '(())()' is good, while the string
# '())' is not.
# Writes "Yes" to stdout if there is a way to make a good string, and "No"
# otherwise.
#
# Examples:
#   match_parens '()(' ')'    # prints: Yes
#   match_parens ')' ')'      # prints: No
match_parens() {
  local a=${1-} b=${2-}
  if _is_balanced "$a$b" || _is_balanced "$b$a"; then
    echo "Yes"
  else
    echo "No"
  fi
}
