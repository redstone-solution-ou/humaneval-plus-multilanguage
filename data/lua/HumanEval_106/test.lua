package.path = "./?.lua;" .. package.path
local solution = require("solution")

local function show(value)
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = tostring(value[i])
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_list(result, expected)
  if type(result) ~= "table" or #result ~= #expected then
    return false
  end
  for i = 1, #expected do
    if result[i] ~= expected[i] then
      return false
    end
  end
  return true
end

local function check(c, n, expected)
  local result = solution.f(n)
  if not same_list(result, expected) then
    error(string.format("case %d: f(%s) returned %s, expected %s", c, show(n), show(result), show(expected)))
  end
end

local function chunk_0000()
  check(0, 5, {1, 2, 6, 24, 15})
  print("ok 0 HEP_OK_TOKEN")
  check(1, 7, {1, 2, 6, 24, 15, 720, 28})
  print("ok 1 HEP_OK_TOKEN")
  check(2, 1, {1})
  print("ok 2 HEP_OK_TOKEN")
  check(3, 3, {1, 2, 6})
  print("ok 3 HEP_OK_TOKEN")
  check(4, 0, {})
  print("ok 4 HEP_OK_TOKEN")
  check(5, 2, {1, 2})
  print("ok 5 HEP_OK_TOKEN")
  check(6, 4, {1, 2, 6, 24})
  print("ok 6 HEP_OK_TOKEN")
  check(7, 6, {1, 2, 6, 24, 15, 720})
  print("ok 7 HEP_OK_TOKEN")
  check(8, 8, {1, 2, 6, 24, 15, 720, 28, 40320})
  print("ok 8 HEP_OK_TOKEN")
  check(9, 10, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800})
  print("ok 9 HEP_OK_TOKEN")
  check(11, 15, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120})
  print("ok 11 HEP_OK_TOKEN")
  check(12, 20, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000, 190, 2432902008176640000})
  print("ok 12 HEP_OK_TOKEN")
  check(13, 12, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600})
  print("ok 13 HEP_OK_TOKEN")
  check(14, 11, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66})
  print("ok 14 HEP_OK_TOKEN")
  check(15, 9, {1, 2, 6, 24, 15, 720, 28, 40320, 45})
  print("ok 15 HEP_OK_TOKEN")
  check(16, 19, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000, 190})
  print("ok 16 HEP_OK_TOKEN")
  check(21, 13, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91})
  print("ok 21 HEP_OK_TOKEN")
  check(22, 18, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000})
  print("ok 22 HEP_OK_TOKEN")
  check(23, 21, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000, 190, 2432902008176640000, 231})
  print("ok 23 HEP_OK_TOKEN")
  check(28, 16, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000})
  print("ok 28 HEP_OK_TOKEN")
  check(32, 17, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153})
  print("ok 32 HEP_OK_TOKEN")
  check(33, 14, {1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200})
  print("ok 33 HEP_OK_TOKEN")
end

chunk_0000()
print("OK")
