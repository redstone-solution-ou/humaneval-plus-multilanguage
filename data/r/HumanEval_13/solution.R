#' Greatest common divisor
#'
#' Return the greatest common divisor of two integers `a` and `b`.
#'
#' @param a A whole number, stored as a double (at most 2^53 in magnitude).
#' @param b A whole number, stored as a double (at most 2^53 in magnitude).
#' @return The greatest common divisor of `a` and `b`, a whole number.
#'
#' @examples
#' greatest_common_divisor(3, 5)
#' # [1] 1
#' greatest_common_divisor(25, 15)
#' # [1] 5
greatest_common_divisor <- function(a, b) {
  a <- abs(a)
  b <- abs(b)
  while (b != 0) {
    r <- a %% b
    a <- b
    b <- r
  }
  a
}
