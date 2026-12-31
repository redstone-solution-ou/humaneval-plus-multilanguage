#' Largest proper divisor
#'
#' For a given number `n`, find the largest number that divides `n` evenly
#' and is smaller than `n`.
#'
#' @param n A whole number, at least 2.
#' @return The largest divisor of `n` that is smaller than `n`, as a number.
#'
#' @examples
#' largest_divisor(15)
#' # [1] 5
largest_divisor <- function(n) {
  # The largest proper divisor is n divided by its smallest divisor above 1.
  d <- 2
  while (d * d <= n) {
    if (n %% d == 0) {
      return(n / d)
    }
    d <- d + 1
  }
  1
}
