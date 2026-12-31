#' Odd numbers of a Collatz sequence
#'
#' Given a positive whole number `n`, return a sorted vector that has the odd
#' numbers in the Collatz sequence of `n`.
#'
#' The Collatz conjecture is a conjecture in mathematics that concerns a
#' sequence defined as follows: start with any positive whole number `n`. Then
#' each term is obtained from the previous term as follows: if the previous
#' term is even, the next term is one half of the previous term. If the
#' previous term is odd, the next term is 3 times the previous term plus 1.
#' The conjecture is that no matter what value of `n`, the sequence will always
#' reach 1.
#'
#' Notes:
#' 1. The Collatz sequence of 1 is `1`.
#' 2. The returned vector is sorted in increasing order.
#'
#' @param n A positive whole number (a double, at most 2^53). Every odd number
#'   of the sequence is also at most 2^53, but an even term can be larger.
#' @return A numeric vector of the odd numbers of the sequence, in increasing
#'   order.
#' @examples
#' # The Collatz sequence for 5 is 5, 16, 8, 4, 2, 1,
#' # so the odd numbers are only 1 and 5.
#' get_odd_collatz(5)  # c(1, 5)
get_odd_collatz <- function(n) {
  odds <- numeric(0)
  while (n != 1) {
    half <- n / 2
    if (half == floor(half)) {
      n <- half
    } else {
      odds <- c(odds, n)
      # (3 * n + 1) / 2, written so that no intermediate value is rounded:
      # 3 * n + 1 can be above 2^53.
      n <- n + (n + 1) / 2
    }
  }
  sort(c(1, odds))
}
