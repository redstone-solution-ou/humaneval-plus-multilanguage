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
  echo "not implemented" >&2; return 1
}
