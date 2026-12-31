# Checks whether a string is a valid file name.
#
# Returns "Yes" if the file's name is valid, and "No" otherwise.
#
# A file's name is valid if and only if all the following conditions are met:
# - There are no more than three digits ("0" to "9") in the file's name.
# - The file's name contains exactly one dot (".").
# - The substring before the dot is not empty, and it starts with a letter
#   of the Latin alphabet ("a" to "z" or "A" to "Z").
# - The substring after the dot is one of "txt", "exe" or "dll".
#
# The string may hold non-ASCII text. A character is a Unicode code point,
# not a byte or a UTF-16 unit.
#
# @param file_name [String] the file's name
# @return [String] "Yes" or "No"
#
# @example
#   file_name_check("example.txt")  # => "Yes"
#   file_name_check("1example.dll") # => "No" (the name should start with a letter of the Latin alphabet)
def file_name_check(file_name)
  return "No" if file_name.count("0-9") > 3

  # Only a letter of the Latin alphabet "a" to "z" or "A" to "Z" may start the name.
  file_name.match?(/\A[a-zA-Z][^.]*\.(?:txt|exe|dll)\z/) ? "Yes" : "No"
end
