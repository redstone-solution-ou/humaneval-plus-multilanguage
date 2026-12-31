# Splits a string containing multiple groups of nested parentheses into
# separate strings, one per group, and returns them as an array.
#
# Separate groups are balanced (each opening parenthesis is properly closed)
# and are not nested within each other. Any spaces in the input string are
# ignored.
#
# @param paren_string [String] the groups of parentheses
# @return [Array<String>] the separate groups, in order, without spaces
#
# @example
#   separate_paren_groups("( ) (( )) (( )( ))")
#   # => ["()", "(())", "(()())"]
def separate_paren_groups(paren_string)
  groups = []
  current = +""
  depth = 0

  paren_string.each_char do |char|
    case char
    when "("
      depth += 1
      current << char
    when ")"
      depth -= 1
      current << char
      if depth.zero?
        groups << current
        current = +""
      end
    end
  end

  groups
end
