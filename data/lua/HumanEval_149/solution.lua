local M = {}

--- Removes the strings of odd length from a list of strings and returns the
--- remaining strings in sorted order.
---
--- The result is sorted by ascending length. Strings of the same length are
--- sorted alphabetically (by code point). The length of a string is its number
--- of UTF-8 characters. The list may contain duplicates, which are kept.
--- The function returns a new list and does not modify `lst`.
---
--- Examples:
---   M.sorted_list_sum({"aa", "a", "aaa"})       --> {"aa"}
---   M.sorted_list_sum({"ab", "a", "aaa", "cd"}) --> {"ab", "cd"}
---
---@param lst string[]
---@return string[]
function M.sorted_list_sum(lst)
  local result = {}
  for _, s in ipairs(lst) do
    if utf8.len(s) % 2 == 0 then
      result[#result + 1] = s
    end
  end
  table.sort(result, function(a, b)
    local len_a, len_b = utf8.len(a), utf8.len(b)
    if len_a ~= len_b then
      return len_a < len_b
    end
    return a < b
  end)
  return result
end

return M
