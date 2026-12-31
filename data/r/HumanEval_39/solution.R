is_prime <- function(x) {
  if (x < 2) {
    return(FALSE)
  }
  if (x < 4) {
    return(TRUE)
  }
  if (x %% 2 == 0) {
    return(FALSE)
  }
  d <- 3
  while (d * d <= x) {
    if (x %% d == 0) {
      return(FALSE)
    }
    d <- d + 2
  }
  TRUE
}

#' N-th prime Fibonacci number
#'
#' Returns the n-th number that is a Fibonacci number and is also prime.
#'
#' @param n A positive whole number, the position in the sequence (from 1).
#' @return A single whole number (numeric), the n-th prime Fibonacci number.
#'
#' @examples
#' prime_fib(1)
#' # [1] 2
#' prime_fib(2)
#' # [1] 3
#' prime_fib(3)
#' # [1] 5
#' prime_fib(4)
#' # [1] 13
#' prime_fib(5)
#' # [1] 89
prime_fib <- function(n) {
  a <- 1
  b <- 2
  count <- 0
  repeat {
    if (is_prime(b)) {
      count <- count + 1
      if (count == n) {
        return(b)
      }
    }
    following <- a + b
    a <- b
    b <- following
  }
}
