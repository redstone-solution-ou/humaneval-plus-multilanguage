local M = {}

--- Finds every occurrence of an integer in a jagged two-dimensional table.
---
--- `lst` is a sequence of rows. It is similar to a matrix, but unlike in a
--- matrix, each row may contain a different number of columns.
--- Given `lst` and an integer `x`, find all the integers equal to `x` and
--- return a sequence of coordinates `{{row1, col1}, {row2, col2}, ...}`.
--- Each coordinate is a table `{row, column}`, and both the row and the column
--- are counted from 0 (not from 1, as Lua indices are).
---
--- The coordinates are sorted by row in ascending order, and the coordinates
--- of the same row are sorted by column in descending order.
---
--- Examples:
---
---     M.get_row({
---       {1, 2, 3, 4, 5, 6},
---       {1, 2, 3, 4, 1, 6},
---       {1, 2, 3, 4, 5, 1},
---     }, 1)  --> {{0, 0}, {1, 4}, {1, 0}, {2, 5}, {2, 0}}
---     M.get_row({}, 1)  --> {}
---     M.get_row({{}, {1}, {1, 2, 3}}, 3)  --> {{2, 2}}
---
---@param lst integer[][]
---@param x integer
---@return integer[][]
function M.get_row(lst, x)
  local coords = {}
  for i, row in ipairs(lst) do
    for j = #row, 1, -1 do
      if row[j] == x then
        coords[#coords + 1] = {i - 1, j - 1}
      end
    end
  end
  return coords
end

return M
