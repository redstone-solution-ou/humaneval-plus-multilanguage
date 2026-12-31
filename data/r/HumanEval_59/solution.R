#' Largest prime factor
#'
#' Return the largest prime factor of `n`. Assume `n > 1` and that `n` is not
#' a prime.
#'
#' @param n A whole number greater than 1 that is not a prime.
#' @return The largest prime factor of `n`, as a single number.
#'
#' @examples
#' largest_prime_factor(13195)
#' # 29
#' largest_prime_factor(2048)
#' # 2
largest_prime_factor <- function(n) {
  largest <- 1
  factor <- 2
  while (factor * factor <= n) {
    while (n %% factor == 0) {
      largest <- factor
      n <- n / factor
    }
    factor <- factor + 1
  }
  if (n > 1) {
    largest <- n
  }
  largest
}
