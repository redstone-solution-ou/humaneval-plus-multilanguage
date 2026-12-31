#!/usr/bin/env bash

# Usage: do_algebra OPERATOR... OPERAND...
#
# Given a list of basic algebra operators, followed by a list of integers,
# build the algebraic expression that puts each operator between two
# consecutive operands, and print the value of this expression to stdout.
#
# The basic algebra operators:
#   Addition ( + )
#   Subtraction ( - )
#   Multiplication ( * )
#   Floor division ( // )
#   Exponentiation ( ** )
#
# The usual precedence applies: ** first (it is right-associative), then
# * and // (from left to right), then + and - (from left to right).
#
# Example:
#   do_algebra '+' '*' '-' 2 3 4 5
#   # result = 2 + 3 * 4 - 5
#   # prints 9
#
# Notes:
#   The number of operators is equal to the number of operands minus one, so
#   the first $# / 2 arguments are the operators and the rest are the operands.
#   The operands are non-negative integers.
#   There is at least one operator, and there are at least two operands.
#   The result can be far outside the range of 64-bit integers: print it
#   exactly, as a decimal integer on a single line.
do_algebra() {
  local k=$(( $# / 2 ))
  local -a ops=("${@:1:k}") nums=("${@:k+1}")
  local i factor=${nums[k]} rest=""

  # Build the bc expression from right to left, so that chains of ** nest
  # to the right: a ** b ** c becomes p(a,p(b,c)).
  for (( i = k - 1; i >= 0; i-- )); do
    case ${ops[i]} in
      '**')
        factor="p(${nums[i]},$factor)"
        ;;
      '//')
        # Each term is non-negative, so truncation is floor division.
        rest="/$factor$rest"
        factor=${nums[i]}
        ;;
      '+' | '-' | '*')
        rest="${ops[i]}$factor$rest"
        factor=${nums[i]}
        ;;
      *)
        printf 'do_algebra: unknown operator: %s\n' "${ops[i]}" >&2
        return 1
        ;;
    esac
  done

  # p handles the bases 0 and 1 apart, because bc rejects huge exponents.
  BC_LINE_LENGTH=0 bc <<EOF
define p(b,e) {
  if (e == 0) return (1)
  if (b <= 1) return (b)
  return (b ^ e)
}
$factor$rest
EOF
}
