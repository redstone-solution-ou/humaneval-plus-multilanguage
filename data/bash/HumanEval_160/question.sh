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
  echo "not implemented" >&2; return 1
}
