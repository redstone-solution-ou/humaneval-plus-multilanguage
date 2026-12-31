package.path = "./?.lua;" .. package.path
local solution = require("solution")

local function check(c, n, expected)
  local result = solution.special_factorial(n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: special_factorial(%d) returned %s, expected %d", c, n, tostring(result), expected))
  end
end

local function chunk_0000()
  check(0, 4, 288)
  print("ok 0 HEP_OK_TOKEN")
  check(1, 5, 34560)
  print("ok 1 HEP_OK_TOKEN")
  check(2, 7, 125411328000)
  print("ok 2 HEP_OK_TOKEN")
  check(3, 1, 1)
  print("ok 3 HEP_OK_TOKEN")
  check(4, 2, 2)
  print("ok 4 HEP_OK_TOKEN")
  check(5, 3, 12)
  print("ok 5 HEP_OK_TOKEN")
  check(6, 6, 24883200)
  print("ok 6 HEP_OK_TOKEN")
  check(7, 8, 5056584744960000)
  print("ok 7 HEP_OK_TOKEN")
end

chunk_0000()
print("OK")
