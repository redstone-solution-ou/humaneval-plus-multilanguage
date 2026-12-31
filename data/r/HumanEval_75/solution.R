#' Is a number the product of three primes?
#'
#' Checks whether `a` is the product of exactly 3 prime numbers. The primes
#' do not have to be distinct: 8 = 2 * 2 * 2 counts.
#'
#' @param a A single whole number, less than 100. It can be zero or negative,
#'   in which case the result is `FALSE`.
#' @return `TRUE` if `a` is the product of exactly 3 primes, `FALSE` otherwise.
#'
#' @examples
#' is_multiply_prime(30)  # TRUE, because 30 = 2 * 3 * 5
is_multiply_prime <- function(a) {
  if (a < 2) {
    return(FALSE)
  }
  count <- 0
  divisor <- 2
  while (divisor * divisor <= a) {
    while (a %% divisor == 0) {
      count <- count + 1
      a <- a / divisor
    }
    divisor <- divisor + 1
  }
  if (a > 1) {
    count <- count + 1
  }
  count == 3
}
