# Usage: separate_paren_groups PAREN_STRING
#
# PAREN_STRING is a string containing multiple groups of nested parentheses.
# Separate those groups into separate strings and write them to stdout, one
# group per line, in the order in which they appear. If there are no groups,
# write nothing.
#
# Separate groups are balanced (each open parenthesis is properly closed) and
# not nested within each other. Ignore any spaces in the input string.
#
# Example:
#   $ separate_paren_groups '( ) (( )) (( )( ))'
#   ()
#   (())
#   (()())
separate_paren_groups() {
  echo "not implemented" >&2; return 1
}
