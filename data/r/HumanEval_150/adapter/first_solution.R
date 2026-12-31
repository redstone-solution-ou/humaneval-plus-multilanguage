#' Choose a value depending on whether a number is prime
#'
#' Returns the value of `x` if `n` is a prime number, and the value of `y`
#' otherwise.
#'
#' @param n A whole number; it may be zero or negative (then it is not prime).
#' @param x The whole number to return when `n` is prime.
#' @param y The whole number to return when `n` is not prime.
#' @return `x` if `n` is prime, `y` otherwise.
#'
#' @examples
#' x_or_y(7, 34, 12)  # 34
#' x_or_y(15, 8, 5)   # 5
x_or_y <- function(n, x, y) {
  if (is_prime(n)) x else y
}

is_prime <- function(n) {
  if (n < 2) {
    return(FALSE)
  }
  if (n < 4) {
    return(TRUE)
  }
  if (n %% 2 == 0) {
    return(FALSE)
  }
  d <- 3
  while (d * d <= n) {
    if (n %% d == 0) {
      return(FALSE)
    }
    d <- d + 2
  }
  TRUE
}
