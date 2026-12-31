local M = {}

--- Reports whether three elements at distinct positions in a list of integers
--- sum to zero.
---
--- Returns true if there are three such elements, and false otherwise. The same
--- value may be used more than once if it occurs more than once in the list.
---
--- Examples:
---   triples_sum_to_zero({1, 3, 5, 0})         --> false
---   triples_sum_to_zero({1, 3, -2, 1})        --> true
---   triples_sum_to_zero({1, 2, 3, 7})         --> false
---   triples_sum_to_zero({2, 4, -5, 3, 9, 7})  --> true
---   triples_sum_to_zero({1})                  --> false
---
---@param numbers integer[]
---@return boolean
function M.triples_sum_to_zero(numbers)
  local n = #numbers
  for i = 1, n - 2 do
    -- Values seen at the positions between i and j.
    local seen = {}
    for j = i + 1, n do
      if seen[-(numbers[i] + numbers[j])] then
        return true
      end
      seen[numbers[j]] = true
    end
  end
  return false
end

return M
