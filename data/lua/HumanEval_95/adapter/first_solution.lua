local M = {}

--- Given a table used as a dictionary, return true if all keys are strings in
--- lower case or all keys are strings in upper case, else return false.
--- A string is in lower case (upper case) if it contains at least one letter
--- and all of its letters are lower case (upper case); other characters, such
--- as digits and underscores, are ignored.
--- The function should return false if the given table is empty.
---
--- Examples:
---   M.check_dict_case({ a = "apple", b = "banana" })                    --> true
---   M.check_dict_case({ a = "apple", A = "banana", B = "banana" })      --> false
---   M.check_dict_case({ a = "apple", [8] = "banana" })                  --> false
---   M.check_dict_case({ Name = "John", Age = "36", City = "Houston" })  --> false
---   M.check_dict_case({ STATE = "NC", ZIP = "12345" })                  --> true
---
---@param dict table<string|integer, string|number>
---@return boolean
function M.check_dict_case(dict)
  if next(dict) == nil then
    return false
  end
  local all_lower, all_upper = true, true
  for key in pairs(dict) do
    if type(key) ~= "string" then
      return false
    end
    local has_lower = key:find("%l") ~= nil
    local has_upper = key:find("%u") ~= nil
    all_lower = all_lower and has_lower and not has_upper
    all_upper = all_upper and has_upper and not has_lower
    if not (all_lower or all_upper) then
      return false
    end
  end
  return true
end

return M
