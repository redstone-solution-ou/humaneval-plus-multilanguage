local function check(c, n, expected)
  local result = solution.get_max_triples(n)
  if result ~= expected then
    error(string.format("case %d: get_max_triples(%s) returned %s, expected %s",
      c, tostring(n), tostring(result), tostring(expected)))
  end
end
