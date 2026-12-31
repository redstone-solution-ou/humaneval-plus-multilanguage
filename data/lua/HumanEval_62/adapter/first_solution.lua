local M = {}

--- Return the derivative of a polynomial, in the same form as the input.
--
-- `coeffs` holds the coefficients of the polynomial, from the constant term up:
-- coeffs[1] + coeffs[2] * x + coeffs[3] * x^2 + ...
--
-- The derivative of a constant (or of an empty list) is an empty table.
--
-- Examples:
--   derivative({3, 1, 2, 4, 5})  --> {1, 4, 12, 20}
--   derivative({1, 2, 3})        --> {2, 6}
--
-- @param coeffs number[] the coefficients of the polynomial
-- @return number[] the coefficients of the derivative
function M.derivative(coeffs)
  local result = {}
  for i = 2, #coeffs do
    result[i - 1] = (i - 1) * coeffs[i]
  end
  return result
end

return M
