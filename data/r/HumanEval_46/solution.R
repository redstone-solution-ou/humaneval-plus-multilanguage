#' Compute the n-th element of the Fib4 number sequence
#'
#' The Fib4 number sequence is a sequence similar to the Fibonacci sequence
#' that is defined as follows:
#'   fib4(0) -> 0
#'   fib4(1) -> 0
#'   fib4(2) -> 2
#'   fib4(3) -> 0
#'   fib4(n) -> fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)
#'
#' Write a function to efficiently compute the n-th element of the Fib4 number
#' sequence. Do not use recursion.
#'
#' @param n A single non-negative whole number, the (zero-based) index of the
#'   element.
#' @return A single whole number (a double), the n-th element of the sequence.
#'
#' @examples
#' fib4(5)
#' # [1] 4
#' fib4(6)
#' # [1] 8
#' fib4(7)
#' # [1] 14
fib4 <- function(n) {
  window <- c(0, 0, 2, 0)
  if (n < 4) {
    return(window[n + 1])
  }
  for (i in seq_len(n - 3)) {
    window <- c(window[-1], sum(window))
  }
  window[4]
}
