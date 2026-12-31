local function check(c, numbers, expected_sum, expected_product)
  local sum, product = solution.sum_product(numbers)
  if sum ~= expected_sum or product ~= expected_product then
    error(string.format("case %d: got (%s, %s), expected (%s, %s)", c,
      tostring(sum), tostring(product),
      tostring(expected_sum), tostring(expected_product)))
  end
end
