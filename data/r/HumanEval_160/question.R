#' Evaluate an algebraic expression
#'
#' Given a vector of basic algebra operators and a vector of integers, build
#' the algebraic expression that puts each operator between two consecutive
#' operands, and return the value of this expression.
#'
#' The basic algebra operators:
#'   Addition       ( "+" )
#'   Subtraction    ( "-" )
#'   Multiplication ( "*" )
#'   Floor division ( "//" )
#'   Exponentiation ( "**" )
#'
#' The usual precedence rules apply: exponentiation comes first and is
#' right-associative, then multiplication and floor division from left to
#' right, then addition and subtraction from left to right.
#'
#' The length of `operator` is equal to the length of `operand` minus one.
#' `operator` has at least one element, and `operand` has at least two.
#'
#' @param operator A character vector of operators.
#' @param operand A numeric vector of non-negative whole numbers.
#' @return The exact value of the expression, as a single whole number. Its
#'   magnitude is at most 2^53, but intermediate values can be larger.
#'
#' @examples
#' # 2 + 3 * 4 - 5
#' do_algebra(c("+", "*", "-"), c(2, 3, 4, 5))  # 9
do_algebra <- function(operator, operand) {
  stop("not implemented")
}
