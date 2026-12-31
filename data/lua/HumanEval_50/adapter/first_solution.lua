local M = {}

--- Returns the string encoded by shifting every character by 5 in the alphabet.
-- A character is a Unicode code point of the UTF-8 string `s`, not a byte.
-- Each code point `c` becomes the lowercase letter with the code
-- `(c + 5 - 97) % 26 + 97`, where 97 is the code of "a".
-- @param s string: the text to encode (UTF-8)
-- @return string: the encoded text
function M.encode_shift(s)
  local out = {}
  for _, c in utf8.codes(s) do
    out[#out + 1] = string.char((c + 5 - 97) % 26 + 97)
  end
  return table.concat(out)
end

--- Takes as input a string encoded with the `encode_shift` function.
-- Returns the decoded string.
--
-- A character is a Unicode code point of the UTF-8 string `s`, not a byte
-- or a UTF-16 unit. Every character, including one outside "a" to "z", is
-- shifted back by 5 with the same modular arithmetic as in `encode_shift`,
-- so each code point of `s` gives exactly one lowercase letter "a" to "z".
-- @param s string: the encoded text (UTF-8)
-- @return string: the decoded text
function M.decode_shift(s)
  local out = {}
  for _, c in utf8.codes(s) do
    out[#out + 1] = string.char((c - 5 - 97) % 26 + 97)
  end
  return table.concat(out)
end

return M
