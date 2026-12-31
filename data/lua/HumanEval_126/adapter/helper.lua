local function check(c, lst, expected)
  local input = table.concat(lst, ", ")
  local result = solution.is_sorted(lst)
  if result ~= expected then
    error(string.format("case %d: is_sorted({%s}) = %s, expected %s",
      c, input, tostring(result), tostring(expected)))
  end
end
