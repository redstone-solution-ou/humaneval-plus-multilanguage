# Checks whether the angle brackets in a string are correctly balanced.
#
# +brackets+ is a string of "<" and ">".
# Returns +true+ if every opening bracket has a corresponding closing bracket,
# and +false+ otherwise.
#
# @param brackets [String] a string of "<" and ">"
# @return [Boolean]
#
# @example
#   correct_bracketing?("<")      # => false
#   correct_bracketing?("<>")     # => true
#   correct_bracketing?("<<><>>") # => true
#   correct_bracketing?("><<>")   # => false
def correct_bracketing?(brackets)
  depth = 0
  brackets.each_char do |char|
    case char
    when "<" then depth += 1
    when ">" then depth -= 1
    end
    return false if depth.negative?
  end
  depth.zero?
end
