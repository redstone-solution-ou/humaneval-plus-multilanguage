#' Derivative of a polynomial
#'
#' `xs` holds the coefficients of a polynomial, in order of increasing degree:
#' xs[1] + xs[2] * x + xs[3] * x^2 + ...
#'
#' @param xs A numeric vector of coefficients.
#' @return A numeric vector with the coefficients of the derivative of this
#'   polynomial, in the same form. It is `numeric(0)` when no coefficient
#'   remains.
#'
#' @examples
#' derivative(c(3, 1, 2, 4, 5))
#' # [1]  1  4 12 20
#' derivative(c(1, 2, 3))
#' # [1] 2 6
derivative <- function(xs) {
  tail_coefs <- xs[-1]
  tail_coefs * seq_along(tail_coefs)
}
