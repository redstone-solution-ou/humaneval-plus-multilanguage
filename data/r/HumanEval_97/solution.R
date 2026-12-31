#' Product of unit digits
#'
#' Complete the function that takes two integers and returns the product of
#' their unit digits. Assume the input is always valid.
#'
#' @param a A whole number (a numeric scalar, possibly negative or beyond the
#'   range of R's 32-bit integers).
#' @param b A whole number, like `a`.
#' @return The product of the unit digits of `a` and `b`, as a numeric scalar.
#'
#' @examples
#' multiply(148, 412)    # 16
#' multiply(19, 28)      # 72
#' multiply(2020, 1851)  # 0
#' multiply(14, -15)     # 20
multiply <- function(a, b) {
  (abs(a) %% 10) * (abs(b) %% 10)
}
