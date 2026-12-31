#' Count the n-digit numbers that start or end with 1
#'
#' Given a positive integer `n`, return the count of the `n`-digit positive
#' integers that start or end with 1.
#'
#' @param n A positive whole number (numeric scalar), the number of digits.
#' @return A whole number (numeric scalar), the count of such integers. It is
#'   at most 2^53, so that a double holds it exactly.
starts_one_ends <- function(n) {
  if (n == 1) {
    return(1)
  }
  # Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
  18 * 10^(n - 2)
}
