# Usage: parse_nested_parens PAREN_STRING
#
# PAREN_STRING is one word that holds multiple groups of nested parentheses,
# separated by spaces. For each group, in order, writes the deepest level of
# nesting of its parentheses to stdout, one integer per line. Writes nothing
# if there are no groups.
# E.g. (()()) has a maximum of two levels of nesting while ((())) has three.
#
# Example:
#   $ parse_nested_parens '(()()) ((())) () ((())()())'
#   2
#   3
#   1
#   3
parse_nested_parens() {
  echo "not implemented" >&2; return 1
}
