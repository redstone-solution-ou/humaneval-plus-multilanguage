#' Check whether a number is a simple power of another number
#'
#' `x` is a simple power of `n` if `n^k == x` for some non-negative
#' integer `k`.
#'
#' @param x A whole number (numeric scalar), the number to check.
#' @param n A whole number (numeric scalar), the base.
#' @return `TRUE` if `x` is a simple power of `n`, `FALSE` otherwise.
#'
#' @examples
#' is_simple_power(1, 4)  # TRUE
#' is_simple_power(2, 2)  # TRUE
#' is_simple_power(8, 2)  # TRUE
#' is_simple_power(3, 2)  # FALSE
#' is_simple_power(3, 1)  # FALSE
#' is_simple_power(5, 3)  # FALSE
is_simple_power <- function(x, n) {
  # The powers of 0, 1 and -1 never grow: they are only 1 and n itself.
  if (abs(n) <= 1) {
    return(x == 1 || x == n)
  }
  power <- 1
  while (abs(power) < abs(x)) {
    power <- power * n
  }
  power == x
}
