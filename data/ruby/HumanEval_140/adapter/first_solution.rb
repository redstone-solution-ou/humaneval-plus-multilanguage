# frozen_string_literal: true

# Replaces every space in +text+ with an underscore. If the string has more
# than 2 consecutive spaces, that whole run of spaces is replaced with a
# single "-" instead.
#
# The text may contain non-ASCII characters. A character is a Unicode code
# point, not a byte or a UTF-16 code unit.
#
# @param text [String] the text to fix
# @return [String] the text with its spaces replaced
#
# @example
#   fix_spaces("Example")      # => "Example"
#   fix_spaces("Example 1")    # => "Example_1"
#   fix_spaces(" Example 2")   # => "_Example_2"
#   fix_spaces(" Example   3") # => "_Example-3"
def fix_spaces(text)
  text.gsub(/ {3,}/, "-").tr(" ", "_")
end
