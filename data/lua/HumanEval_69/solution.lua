local M = {}

--- Returns the greatest integer in a list whose frequency is greater than or
--- equal to its own value.
---
--- You are given a non-empty list of positive integers. The frequency of an
--- integer is the number of times it appears in the list. If no such integer
--- exists, return -1.
---
--- Examples:
---   M.search({4, 1, 2, 2, 3, 1})          --> 2
---   M.search({1, 2, 2, 3, 3, 3, 4, 4, 4}) --> 3
---   M.search({5, 5, 4, 4, 4})             --> -1
---
---@param lst integer[] a non-empty list of positive integers
---@return integer # the greatest such integer, or -1 if there is none
function M.search(lst)
  local counts = {}
  for _, value in ipairs(lst) do
    counts[value] = (counts[value] or 0) + 1
  end

  local best = -1
  for value, count in pairs(counts) do
    if value > 0 and count >= value and value > best then
      best = value
    end
  end
  return best
end

return M
