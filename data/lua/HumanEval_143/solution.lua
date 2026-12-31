local M = {}

local function is_prime(n)
  if n < 2 then
    return false
  end
  local d = 2
  while d * d <= n do
    if n % d == 0 then
      return false
    end
    d = d + 1
  end
  return true
end

--- Returns the words of a sentence whose lengths are prime numbers.
--
-- You are given a string that represents a sentence. The sentence contains
-- some words separated by a space. Return a string that contains the words
-- from the original sentence whose lengths are prime numbers, separated by a
-- space. The order of the words in the new string is the same as in the
-- original one.
--
-- Example 1:
--   words_in_sentence("This is a test") --> "is"
--
-- Example 2:
--   words_in_sentence("lets go for swimming") --> "go for"
--
-- Constraints:
--   * 1 <= #sentence <= 100
--   * sentence contains only letters (and the spaces between the words)
--
-- @param sentence string
-- @return string
function M.words_in_sentence(sentence)
  local words = {}
  for word in sentence:gmatch("%S+") do
    if is_prime(#word) then
      words[#words + 1] = word
    end
  end
  return table.concat(words, " ")
end

return M
