local solution = require("solution")

local function check(c, n, p, expected)
  local result = solution.modp(n, p)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: modp(%d, %d) returned %s, expected %d",
      c, n, p, tostring(result), expected))
  end
end
