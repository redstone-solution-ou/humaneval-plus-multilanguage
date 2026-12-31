#' Evaluate a polynomial
#'
#' Evaluates the polynomial with coefficients `xs` at the point `x`:
#' xs[1] + xs[2] * x + xs[3] * x^2 + ... + xs[n] * x^(n - 1)
#'
#' @param xs Numeric vector of coefficients, constant term first.
#' @param x A single number.
#' @return The value of the polynomial at `x`.
poly <- function(xs, x) {
  # Add the terms one by one, left to right, in doubles.
  total <- 0
  for (i in seq_along(xs)) {
    total <- total + xs[i] * x^(i - 1)
  }
  total
}

#' Find a zero of a polynomial
#'
#' Finds a number `x` such that `poly(xs, x)` is zero (up to a small numerical
#' error). Returns only one zero, even if there are many.
#'
#' `xs` always has an even number of coefficients, and its last coefficient
#' (the one of the highest power) is not zero, which guarantees that a
#' solution exists.
#'
#' @param xs Numeric vector of coefficients, constant term first.
#' @return A single number, a zero of the polynomial.
#' @examples
#' round(find_zero(c(1, 2)), 2)  # f(x) = 1 + 2x
#' #> [1] -0.5
#' # (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
#' round(find_zero(c(-6, 11, -6, 1)), 2)
#' #> [1] 1
find_zero <- function(xs) {
  stop("not implemented")
}
