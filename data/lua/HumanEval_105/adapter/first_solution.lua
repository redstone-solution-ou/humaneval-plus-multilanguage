local M = {}

local NAMES = {
  "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine",
}

--- Keeps the integers of `arr` that are between 1 and 9 inclusive, sorts them
--- in descending order, and replaces each one by its name: "One", "Two",
--- "Three", "Four", "Five", "Six", "Seven", "Eight" or "Nine".
---
--- Any other integer is ignored. If the array is empty, the result is an empty
--- table. The input table is not modified.
---
--- Examples:
---
---     by_length({2, 1, 1, 4, 5, 8, 2, 3})
---       -- sorted:   {1, 1, 2, 2, 3, 4, 5, 8}
---       -- reversed: {8, 5, 4, 3, 2, 2, 1, 1}
---       --> {"Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"}
---
---     by_length({})
---       --> {}
---
---     by_length({1, -1, 55})  -- -1 and 55 are ignored
---       --> {"One"}
---
---@param arr integer[]
---@return string[]
function M.by_length(arr)
  local digits = {}
  for _, n in ipairs(arr) do
    if n >= 1 and n <= 9 then
      digits[#digits + 1] = n
    end
  end
  table.sort(digits, function(a, b) return a > b end)

  local names = {}
  for i, d in ipairs(digits) do
    names[i] = NAMES[d]
  end
  return names
end

return M
