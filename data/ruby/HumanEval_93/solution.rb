# Encodes a message by swapping the case of every letter and replacing each
# vowel with the letter that appears 2 places after it in the English alphabet.
#
# Assume that the message contains only letters and spaces.
#
# @param message [String] the message to encode
# @return [String] the encoded message
#
# @example
#   encode("test")              # => "TGST"
#   encode("This is a message") # => "tHKS KS C MGSSCGG"
def encode(message)
  message.swapcase.tr("aeiouAEIOU", "cgkqwCGKQW")
end
