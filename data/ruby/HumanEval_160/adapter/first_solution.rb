# frozen_string_literal: true

# Builds an algebraic expression from a list of operators and a list of
# operands, and returns the value of this expression.
#
# The operators are placed, in order, between consecutive operands. The usual
# precedence rules apply: exponentiation binds tightest and is
# right-associative, then come multiplication and floor division, then
# addition and subtraction (these last four are left-associative).
#
# The basic algebra operations, given as strings:
# * Addition ("+")
# * Subtraction ("-")
# * Multiplication ("*")
# * Floor division ("//"), which is the integer division of Ruby
# * Exponentiation ("**")
#
# The length of +operator+ is equal to the length of +operand+ minus one.
# +operator+ has at least one operator, and +operand+ has at least two
# operands. The result can be arbitrarily large.
#
# @example
#   # 2 + 3 * 4 - 5
#   do_algebra(["+", "*", "-"], [2, 3, 4, 5]) # => 9
#
# @param operator [Array<String>] the operators
# @param operand [Array<Integer>] the non-negative operands
# @return [Integer] the value of the expression
def do_algebra(operator, operand)
  operators = operator.dup
  values = operand.dup

  # Exponentiation is right-associative, so reduce it from right to left.
  (operators.size - 1).downto(0) do |i|
    next unless operators[i] == "**"

    exponent = values.delete_at(i + 1)
    values[i] = values[i]**exponent
    operators.delete_at(i)
  end

  # Accumulate signed terms; each term is a chain of "*" and "//".
  total = 0
  sign = 1
  term = values.first
  operators.zip(values.drop(1)) do |op, value|
    case op
    when "*"
      term *= value
    when "//"
      term = term.div(value)
    when "+", "-"
      total += sign * term
      sign = op == "+" ? 1 : -1
      term = value
    else
      raise ArgumentError, "unknown operator: #{op.inspect}"
    end
  end

  total + sign * term
end
