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
  error("not implemented")
end

return M
