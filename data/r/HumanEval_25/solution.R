#' Prime factorization of an integer
#'
#' Returns the prime factors of the given integer, in order from smallest to
#' largest. Each factor is listed as many times as it appears in the
#' factorization, so the product of all the factors is equal to `n`.
#'
#' @param n A whole number greater than 1, stored as a double. It may be
#'   larger than `.Machine$integer.max`, but is at most 2^53.
#' @return A numeric vector of the prime factors of `n`, in ascending order.
#'
#' @examples
#' factorize(8)
#' # [1] 2 2 2
#' factorize(25)
#' # [1] 5 5
#' factorize(70)
#' # [1] 2 5 7
factorize <- function(n) {
  n <- as.numeric(n)
  factors <- numeric(0)
  divisor <- 2
  while (divisor * divisor <= n) {
    while (n %% divisor == 0) {
      factors <- c(factors, divisor)
      n <- n / divisor
    }
    divisor <- if (divisor == 2) 3 else divisor + 2
  }
  if (n > 1) {
    factors <- c(factors, n)
  }
  factors
}
