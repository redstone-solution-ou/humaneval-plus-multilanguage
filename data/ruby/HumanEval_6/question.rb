# Returns the deepest level of nesting of each group of parentheses.
#
# The input is a string that holds multiple groups of nested parentheses,
# separated by spaces. For each group, in order, the result holds the deepest
# level of nesting of its parentheses.
# E.g. (()()) has a maximum of two levels of nesting while ((())) has three.
#
# @param paren_string [String] groups of parentheses separated by spaces
# @return [Array<Integer>] the maximum nesting depth of each group
#
# @example
#   parse_nested_parens("(()()) ((())) () ((())()())") # => [2, 3, 1, 3]
def parse_nested_parens(paren_string)
  raise NotImplementedError
end
