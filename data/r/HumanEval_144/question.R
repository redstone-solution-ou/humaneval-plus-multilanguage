#' Check whether the product of two fractions is a whole number
#'
#' Simplifies the expression `x * n` and tells whether it evaluates to a whole
#' number. Both `x` and `n` are string representations of a fraction, in the
#' format `"<numerator>/<denominator>"`, where both the numerator and the
#' denominator are positive whole numbers.
#'
#' You can assume that `x` and `n` are valid fractions, and that they do not
#' have zero as denominator. The result must be exact, even when the product of
#' the numerators or of the denominators is too large for a double to hold
#' exactly.
#'
#' @param x A string, the first fraction.
#' @param n A string, the second fraction.
#' @return `TRUE` if `x * n` evaluates to a whole number, `FALSE` otherwise.
#'
#' @examples
#' simplify("1/5", "5/1")   # TRUE
#' simplify("1/6", "2/1")   # FALSE
#' simplify("7/10", "10/2") # FALSE
simplify <- function(x, n) {
  stop("not implemented")
}
