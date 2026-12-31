#' Digit sum in binary
#'
#' Given a non-negative integer `n`, compute the sum of its decimal digits
#' and return that sum written in binary.
#'
#' @param n A single whole number, with 0 <= n <= 10000.
#' @return A character string: the binary representation of the digit sum,
#'   without leading zeros ("0" when the sum is zero).
#'
#' @examples
#' solve(1000)  # the sum of digits is 1, the result is "1"
#' solve(150)   # the sum of digits is 6, the result is "110"
#' solve(147)   # the sum of digits is 12, the result is "1100"
solve <- function(n) {
  total <- 0
  while (n > 0) {
    total <- total + n %% 10
    n <- n %/% 10
  }
  if (total == 0) {
    return("0")
  }
  bits <- character(0)
  while (total > 0) {
    bits <- c(if (total %% 2 == 1) "1" else "0", bits)
    total <- total %/% 2
  }
  paste(bits, collapse = "")
}
