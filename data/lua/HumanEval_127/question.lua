local M = {}

--- Determines whether the length of the intersection of two intervals is a
--- prime number.
---
--- Each interval is a pair of integers `{start, end}`, for example `{1, 2}`.
--- The intervals are closed, which means that an interval includes both its
--- start and its end. For each interval, it is assumed that its start is less
--- than or equal to its end.
---
--- For example, the intersection of the intervals `{1, 3}` and `{2, 4}` is
--- `{2, 3}`. Its length is 1, which is not a prime number.
---
--- If the length of the intersection is a prime number, return "YES",
--- otherwise return "NO". If the two intervals don't intersect, return "NO".
---
--- Examples:
---   M.intersection({1, 2}, {2, 3})    --> "NO"
---   M.intersection({-1, 1}, {0, 4})   --> "NO"
---   M.intersection({-3, -1}, {-5, 5}) --> "YES"
---
---@param interval1 integer[] the first interval, {start, end}
---@param interval2 integer[] the second interval, {start, end}
---@return string # "YES" or "NO"
function M.intersection(interval1, interval2)
  error("not implemented")
end

return M
