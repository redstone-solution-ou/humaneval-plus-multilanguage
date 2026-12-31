local function check(c, x, n, expected)
  local result = solution.simplify(x, n)
  if result ~= expected then
    error(string.format("case %d: simplify(%q, %q) returned %s, expected %s",
      c, x, n, tostring(result), tostring(expected)), 0)
  end
end
