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
  local s="$1 " # the trailing space closes the last group
  local i depth=0 max=0 in_group=0
  for ((i = 0; i < ${#s}; i++)); do
    case "${s:i:1}" in
      ' ')
        if ((in_group)); then
          printf '%d\n' "$max"
        fi
        depth=0 max=0 in_group=0
        ;;
      '(')
        in_group=1
        depth=$((depth + 1))
        if ((depth > max)); then
          max=$depth
        fi
        ;;
      ')')
        in_group=1
        depth=$((depth - 1))
        ;;
    esac
  done
  return 0
}
