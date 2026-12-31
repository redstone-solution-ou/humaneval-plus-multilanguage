# Returns true if all parentheses in the string are balanced.
def balanced_parens?(string)
  depth = 0
  string.each_char do |char|
    depth += char == "(" ? 1 : -1
    return false if depth.negative?
  end
  depth.zero?
end

# You are given an array of two strings, both consisting only of open
# parentheses "(" and close parentheses ")".
# Your job is to check whether it is possible to concatenate the two strings
# in some order so that the resulting string is good.
#
# A string is considered good if and only if all of its parentheses are
# balanced. For example, the string "(())()" is good, while the string
# "())" is not.
#
# Returns "Yes" if there is a way to make a good string, and "No" otherwise.
#
# @param strings [Array<String>] the two strings to concatenate
# @return [String] "Yes" or "No"
#
# @example
#   match_parens(["()(", ")"]) # => "Yes"
#   match_parens([")", ")"])   # => "No"
def match_parens(strings)
  strings.permutation.any? { |parts| balanced_parens?(parts.join) } ? "Yes" : "No"
end
