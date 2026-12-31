local M = {}

--- Filter a list of strings, keeping only the ones that contain the given substring.
-- The substring is matched literally (it is not a Lua pattern), and the order
-- of the strings is preserved.
--
-- Examples:
--   filter_by_substring({}, "a")
--   --> {}
--   filter_by_substring({"abc", "bacd", "cde", "array"}, "a")
--   --> {"abc", "bacd", "array"}
--
---@param strings string[]
---@param substring string
---@return string[]
function M.filter_by_substring(strings, substring)
  local result = {}
  for _, s in ipairs(strings) do
    if s:find(substring, 1, true) then
      result[#result + 1] = s
    end
  end
  return result
end

return M
