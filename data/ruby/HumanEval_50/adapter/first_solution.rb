# frozen_string_literal: true

# Returns the encoded string, made by shifting every character of +s+
# by 5 in the alphabet.
#
# A character is a Unicode code point (not a byte or a UTF-16 unit). Each code
# point +c+ becomes <tt>(c + 5 - "a".ord) % 26 + "a".ord</tt>, so the result
# holds only the letters "a" to "z".
#
#   encode_shift("xgfiasyijs") # => "clknfxdnox"
#
# @param s [String]
# @return [String]
def encode_shift(s)
  s.codepoints.map { |c| (c + 5 - "a".ord) % 26 + "a".ord }.pack("U*")
end

# Takes a string encoded with +encode_shift+ and returns the decoded string.
#
# A character is a Unicode code point (not a byte or a UTF-16 unit). The input
# may also hold characters outside "a" to "z", including non-ASCII text. They
# are not kept as they are: the same modular shift, by 5 in the opposite
# direction, applies to every code point, relative to "a" and modulo 26. The
# result thus has one letter from "a" to "z" for each code point of +s+.
#
#   decode_shift("clknfxdnox")           # => "xgfiasyijs"
#   decode_shift("tantywccpjkimslotpzs") # => "oviotrxxkefdhngjokun"
#
# @param s [String]
# @return [String]
def decode_shift(s)
  s.codepoints.map { |c| (c - 5 - "a".ord) % 26 + "a".ord }.pack("U*")
end
