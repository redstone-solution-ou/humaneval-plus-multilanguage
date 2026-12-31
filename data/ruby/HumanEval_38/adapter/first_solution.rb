# Returns the string encoded by cycling groups of three characters.
#
# @param s [String]
# @return [String]
def encode_cyclic(s)
  # Split the string into groups of 3 characters (the last one may be shorter),
  # then cycle the characters of each group, unless it has fewer than 3.
  s.each_char.each_slice(3).map { |group| group.size == 3 ? group.rotate(1).join : group.join }.join
end

# Takes as input a string encoded with the +encode_cyclic+ method.
# Returns the decoded string.
#
# @param s [String]
# @return [String]
def decode_cyclic(s)
  s.each_char.each_slice(3).map { |group| group.size == 3 ? group.rotate(-1).join : group.join }.join
end
