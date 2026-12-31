#' Evaluate a polynomial
#'
#' Evaluates the polynomial with coefficients `xs` at the point `x`:
#' xs[1] + xs[2] * x + xs[3] * x^2 + ... + xs[n] * x^(n - 1)
#'
#' @param xs Numeric vector of coefficients, constant term first.
#' @param x A single number.
#' @return The value of the polynomial at `x`.
poly <- function(xs, x) {
  sum(xs * x^(seq_along(xs) - 1))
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
  # Widen the bracket until the polynomial changes sign over it.
  lo <- -1
  hi <- 1
  while (sign(poly(xs, lo)) * sign(poly(xs, hi)) > 0) {
    lo <- lo * 2
    hi <- hi * 2
  }

  f_lo <- poly(xs, lo)
  f_hi <- poly(xs, hi)
  if (f_lo == 0) return(lo)
  if (f_hi == 0) return(hi)

  # Bisect until no double lies strictly between the bounds.
  repeat {
    mid <- (lo + hi) / 2
    if (mid <= lo || mid >= hi) break
    f_mid <- poly(xs, mid)
    if (f_mid == 0) return(mid)
    if (sign(f_mid) == sign(f_lo)) {
      lo <- mid
      f_lo <- f_mid
    } else {
      hi <- mid
      f_hi <- f_mid
    }
  }

  if (abs(f_lo) < abs(f_hi)) lo else hi
}
