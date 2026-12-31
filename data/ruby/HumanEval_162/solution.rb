require "digest"

# Returns the MD5 hash of the string +text+ as a lowercase hexadecimal string.
# Returns +nil+ if +text+ is an empty string.
#
# @param text [String]
# @return [String, nil]
#
# @example
#   string_to_md5("Hello world") # => "3e25960a79dbc69b674cd4ec67a72c62"
def string_to_md5(text)
  return nil if text.empty?

  Digest::MD5.hexdigest(text)
end
