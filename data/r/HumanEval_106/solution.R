#' Factorials and sums by index
#'
#' Returns a vector of length `n` whose element at index `i` is the factorial
#' of `i` if `i` is even, or the sum of the numbers from 1 to `i` otherwise.
#' Indices start from 1. The factorial of `i` is the product of the numbers
#' from 1 to `i` (1 * 2 * ... * i).
#'
#' @param n A non-negative whole number, the length of the result.
#' @return A numeric vector of length `n` (`numeric(0)` if `n` is 0).
#' @examples
#' f(5)  # c(1, 2, 6, 24, 15)
f <- function(n) {
  i <- as.numeric(seq_len(n))
  result <- cumsum(i)
  even <- i %% 2 == 0
  result[even] <- cumprod(i)[even]
  result
}
