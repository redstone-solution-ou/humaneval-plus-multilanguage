local function check(c, file_name, expected)
  local result = solution.file_name_check(file_name)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
