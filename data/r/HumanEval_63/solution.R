#' Compute the n-th element of the FibFib number sequence
#'
#' The FibFib number sequence is a sequence similar to the Fibonacci sequence
#' that is defined as follows:
#'
#'   fibfib(0) == 0
#'   fibfib(1) == 0
#'   fibfib(2) == 1
#'   fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
#'
#' Write a function to efficiently compute the n-th element of the FibFib
#' number sequence.
#'
#' @param n A single non-negative whole number.
#' @return A single number: the n-th element of the sequence. Results are
#'   whole numbers of at most 2^53, which a double holds exactly.
#'
#' @examples
#' fibfib(1)
#' # [1] 0
#' fibfib(5)
#' # [1] 4
#' fibfib(8)
#' # [1] 24
fibfib <- function(n) {
  window <- c(0, 0, 1)
  for (i in seq_len(n)) {
    window <- c(window[2], window[3], sum(window))
  }
  window[1]
}
