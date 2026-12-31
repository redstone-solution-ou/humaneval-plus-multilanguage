#' N-th Fibonacci number
#'
#' @param n A non-negative whole number.
#' @return The `n`-th Fibonacci number, as a double.
#' @examples
#' fib(10)
#' # 55
#' fib(1)
#' # 1
#' fib(8)
#' # 21
fib <- function(n) {
  a <- 0
  b <- 1
  for (i in seq_len(n)) {
    following <- a + b
    a <- b
    b <- following
  }
  a
}
