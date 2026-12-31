# Encrypts a string by rotating the alphabet.
#
# The alphabet is rotated so that each lowercase letter shifts down by two
# multiplied by two places, wrapping around from "z" to "a". Every character
# other than a lowercase letter "a" to "z" is left unchanged.
#
# @param s [String] the string to encrypt
# @return [String] the encrypted string
#
# @example
#   encrypt("hi")        # => "lm"
#   encrypt("asdfghjkl") # => "ewhjklnop"
#   encrypt("gf")        # => "kj"
#   encrypt("et")        # => "ix"
def encrypt(s)
  raise NotImplementedError
end
