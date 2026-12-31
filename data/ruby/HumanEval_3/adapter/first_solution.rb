# Takes a list of deposit and withdrawal operations on a bank account that
# starts with a zero balance. Returns +true+ if the balance of the account
# falls below zero at any point, and +false+ otherwise.
#
# @param operations [Array<Integer>] the deposits (positive) and withdrawals (negative)
# @return [Boolean] whether the balance ever falls below zero
#
# @example
#   below_zero?([1, 2, 3])     # => false
#   below_zero?([1, 2, -4, 5]) # => true
def below_zero?(operations)
  balance = 0
  operations.any? do |operation|
    balance += operation
    balance.negative?
  end
end
