package.path = "./?.lua;" .. package.path
local solution = require("solution")

local function check(c, n, expected)
  local result = solution.prime_fib(n)
  if result ~= expected then
    error(string.format("case %d: prime_fib(%s) returned %s, expected %s",
      c, tostring(n), tostring(result), tostring(expected)))
  end
end

local function chunk_0000()
  check(0, 1, 2)
  print("ok 0 HEP_OK_TOKEN")
  check(1, 2, 3)
  print("ok 1 HEP_OK_TOKEN")
  check(2, 3, 5)
  print("ok 2 HEP_OK_TOKEN")
  check(3, 4, 13)
  print("ok 3 HEP_OK_TOKEN")
  check(4, 5, 89)
  print("ok 4 HEP_OK_TOKEN")
  check(5, 6, 233)
  print("ok 5 HEP_OK_TOKEN")
  check(6, 7, 1597)
  print("ok 6 HEP_OK_TOKEN")
  check(7, 8, 28657)
  print("ok 7 HEP_OK_TOKEN")
  check(8, 9, 514229)
  print("ok 8 HEP_OK_TOKEN")
  check(9, 10, 433494437)
  print("ok 9 HEP_OK_TOKEN")
  check(10, 11, 2971215073)
  print("ok 10 HEP_OK_TOKEN")
  check(11, 12, 99194853094755497)
  print("ok 11 HEP_OK_TOKEN")
end

chunk_0000()
print("OK")
