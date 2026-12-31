local M = {}

--- Filter a list of arbitrary Lua values, keeping only the integers.
---
--- The integers are returned in a new list, in their original order. Only
--- numbers of the integer subtype count: floats (even those with an integral
--- value, such as 3.0), numeric strings, booleans and tables are dropped.
--- Nested tables are not searched. The list contains no nil.
---
--- Examples:
---   filter_integers({"a", 3.14, 5})           --> {5}
---   filter_integers({1, 2, 3, "abc", {}, {}}) --> {1, 2, 3}
---
---@param values any[]
---@return integer[]
function M.filter_integers(values)
  local result = {}
  for _, value in ipairs(values) do
    if math.type(value) == "integer" then
      result[#result + 1] = value
    end
  end
  return result
end

return M
