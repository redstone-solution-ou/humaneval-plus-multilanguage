# Checks whether the keys of a hash all have the same case.
#
# Returns true if all keys are strings in lower case or all keys are strings
# in upper case, and false otherwise. A string is in lower (upper) case when it
# has at least one cased letter and all its cased letters are lower (upper)
# case; other characters, such as digits, spaces and underscores, are ignored.
#
# Returns false if the given hash is empty.
#
# @param hash [Hash] the hash to check; its keys can be of any type
# @return [Boolean]
#
# @example
#   check_dict_case({ "a" => "apple", "b" => "banana" })                         # => true
#   check_dict_case({ "a" => "apple", "A" => "banana", "B" => "banana" })        # => false
#   check_dict_case({ "a" => "apple", 8 => "banana" })                           # => false
#   check_dict_case({ "Name" => "John", "Age" => "36", "City" => "Houston" })    # => false
#   check_dict_case({ "STATE" => "NC", "ZIP" => "12345" })                       # => true
def check_dict_case(hash)
  keys = hash.keys
  return false if keys.empty?
  return false unless keys.all?(String)

  keys.all? { |key| lower_case?(key) } || keys.all? { |key| upper_case?(key) }
end

def lower_case?(string)
  string.match?(/\p{Lower}/) && !string.match?(/[\p{Upper}\p{Lt}]/)
end

def upper_case?(string)
  string.match?(/\p{Upper}/) && !string.match?(/[\p{Lower}\p{Lt}]/)
end
