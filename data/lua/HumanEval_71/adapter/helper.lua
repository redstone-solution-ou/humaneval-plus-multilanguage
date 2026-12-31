local function close_to(result, expected)
  return math.type(result) ~= nil
    and math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function check(n, a, b, c, expected)
  local result = solution.triangle_area(a, b, c)
  if not close_to(result, expected) then
    error(string.format("case %d: triangle_area(%s, %s, %s) returned %s, expected %s",
      n, tostring(a), tostring(b), tostring(c), tostring(result), tostring(expected)))
  end
end
