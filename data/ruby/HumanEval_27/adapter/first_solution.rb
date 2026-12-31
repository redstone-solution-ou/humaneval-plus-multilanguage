# Returns a copy of +string+ with its lowercase characters converted to
# uppercase and its uppercase characters converted to lowercase. All other
# characters (including titlecase characters such as "ǅ") stay unchanged.
#
# The string is UTF-8 text, and a character is a Unicode code point, not a byte
# or a UTF-16 unit. The conversion uses the full Unicode case mappings, so the
# result can be longer than the input ("ß" becomes "SS"). A capital sigma "Σ"
# at the end of a word becomes the final sigma "ς", and "σ" elsewhere.
#
# @param string [String]
# @return [String]
#
# @example
#   flip_case("Hello") # => "hELLO"
def flip_case(string)
  string.gsub(/\p{Upper}|\p{Lower}/) do |char|
    before = Regexp.last_match.pre_match
    after = Regexp.last_match.post_match
    if char == "Σ"
      final_sigma?(before, after) ? "ς" : "σ"
    elsif char.match?(/\p{Upper}/)
      char.downcase
    else
      char.upcase
    end
  end
end

# Tells whether a capital sigma between +before+ and +after+ ends a word: the
# nearest character that is not case-ignorable is cased on the left side, and
# is missing or not cased on the right side.
def final_sigma?(before, after)
  left = before[/\P{Case_Ignorable}(?=\p{Case_Ignorable}*\z)/]
  right = after[/\P{Case_Ignorable}/]
  cased_char?(left) && !cased_char?(right)
end

def cased_char?(char)
  !char.nil? && char.match?(/\p{Cased}/)
end
