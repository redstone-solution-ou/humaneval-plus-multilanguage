#' Product of the odd digits
#'
#' Given a positive integer `n`, return the product of its odd digits.
#' Return 0 if all digits are even.
#'
#' @param n A positive whole number (a numeric scalar, at most 2^53).
#' @return A numeric scalar: the product of the odd digits of `n`, or 0 if
#'   all digits are even.
#'
#' @examples
#' digits(1)   # 1
#' digits(4)   # 0
#' digits(235) # 15
digits <- function(n) {
  product <- 1
  found_odd <- FALSE
  while (n > 0) {
    digit <- n %% 10
    if (digit %% 2 == 1) {
      product <- product * digit
      found_odd <- TRUE
    }
    n <- (n - digit) / 10
  }
  if (found_odd) product else 0
}
