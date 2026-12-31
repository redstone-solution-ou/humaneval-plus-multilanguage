local M = {}

--- Detects whether a bank account balance ever falls below zero.
--
-- You are given a list of deposit and withdrawal operations on a bank account
-- that starts with a zero balance. Return `true` if at any point the balance
-- of the account falls below zero, and `false` otherwise.
--
-- Examples:
--
--     M.below_zero({1, 2, 3})      --> false
--     M.below_zero({1, 2, -4, 5})  --> true
--
---@param operations integer[] deposits (positive) and withdrawals (negative)
---@return boolean
function M.below_zero(operations)
  error("not implemented")
end

return M
