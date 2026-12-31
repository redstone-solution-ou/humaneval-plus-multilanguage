local M = {}

--- Check whether the length of a string is a prime number.
-- The length is the number of characters (UTF-8 code points), not bytes.
--
-- Examples:
--   prime_length("Hello")   --> true
--   prime_length("abcdcba") --> true
--   prime_length("kittens") --> true
--   prime_length("orange")  --> false
--
---@param s string a valid UTF-8 string
---@return boolean # true if the length is prime, false otherwise
function M.prime_length(s)
  local n = utf8.len(s)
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

return M
