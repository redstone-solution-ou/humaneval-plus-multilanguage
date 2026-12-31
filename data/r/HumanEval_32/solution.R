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

# Bisect a bracket [lo, hi] over which the polynomial changes sign, until no
# double lies strictly between the bounds. Returns the better bound.
bisect_zero <- function(xs, lo, hi) {
  f_lo <- poly(xs, lo)
  f_hi <- poly(xs, hi)
  if (f_lo == 0) return(lo)
  if (f_hi == 0) return(hi)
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
  candidates <- numeric(0)

  # Widen the bracket until the polynomial changes sign over it. With a zero
  # last coefficient, the sign may never change: stop when poly() overflows.
  lo <- -1
  hi <- 1
  bracketed <- FALSE
  repeat {
    f_lo <- poly(xs, lo)
    f_hi <- poly(xs, hi)
    if (!is.finite(f_lo) || !is.finite(f_hi)) break
    if (sign(f_lo) * sign(f_hi) <= 0) {
      bracketed <- TRUE
      break
    }
    lo <- lo * 2
    hi <- hi * 2
  }
  if (bracketed) {
    candidates <- c(candidates, bisect_zero(xs, lo, hi))
    if (abs(poly(xs, candidates[1])) <= 1e-9) return(candidates[1])
  }

  # A polynomial may have several real zeros, and the rounding error of
  # poly() grows with the magnitude of x. Refine each real zero and keep the
  # one where poly() is the closest to zero.
  roots <- tryCatch(polyroot(xs), error = function(e) complex(0))
  for (root in roots) {
    r <- Re(root)
    scale <- max(abs(r), 1)
    if (!is.finite(r) || abs(Im(root)) > 1e-6 * scale) next
    h <- scale * 1e-12
    while (h <= scale && sign(poly(xs, r - h)) * sign(poly(xs, r + h)) > 0) {
      h <- h * 4
    }
    if (sign(poly(xs, r - h)) * sign(poly(xs, r + h)) <= 0) {
      candidates <- c(candidates, bisect_zero(xs, r - h, r + h))
    } else {
      candidates <- c(candidates, r)
    }
  }

  values <- abs(vapply(candidates, function(x) poly(xs, x), numeric(1)))
  candidates[which.min(values)]
}
