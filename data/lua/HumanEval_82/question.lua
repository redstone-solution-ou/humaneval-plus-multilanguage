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
  error("not implemented")
end

return M
