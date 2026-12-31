local M = {}

--- Determines whether an array can be sorted by right shifts alone.
---
--- We have an array `arr` of N integers arr[1], arr[2], ..., arr[N]. The
--- numbers in the array are randomly ordered. Your task is to determine if it
--- is possible to get an array sorted in non-decreasing order by performing
--- the following operation on the given array:
---     You are allowed to perform the right shift operation any number of times.
---
--- One right shift operation means shifting all elements of the array by one
--- position to the right. The last element of the array is moved to the
--- starting position in the array, i.e. index 1.
---
--- If it is possible to obtain the sorted array by performing the above
--- operation, return true, else return false.
--- If the given array is empty, return true.
---
--- Note: The given array is guaranteed to have unique elements.
---
--- Examples:
---
---     M.move_one_ball({3, 4, 5, 1, 2}) --> true
---     Explanation: By performing 2 right shift operations, non-decreasing
---                  order can be achieved for the given array.
---
---     M.move_one_ball({3, 5, 4, 1, 2}) --> false
---     Explanation: It is not possible to get non-decreasing order for the
---                  given array by performing any number of right shift
---                  operations.
---
---@param arr integer[]
---@return boolean
function M.move_one_ball(arr)
  -- A rotation of a sorted array has at most one descent, counted circularly.
  local n = #arr
  local descents = 0
  for i = 1, n do
    local following = arr[i % n + 1]
    if arr[i] > following then
      descents = descents + 1
    end
  end
  return descents <= 1
end

return M
