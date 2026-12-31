#' Tribonacci sequence
#'
#' Everyone knows the Fibonacci sequence, it was studied deeply by
#' mathematicians in the last couple of centuries. However, what people don't
#' know is the Tribonacci sequence. It is defined by the recurrence:
#'
#'   tri(1) = 3
#'   tri(n) = 1 + n / 2, if n is even.
#'   tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
#'
#' For example (terms of the sequence):
#'
#'   tri(2) = 1 + (2 / 2) = 2
#'   tri(4) = 3
#'   tri(3) = tri(2) + tri(1) + tri(4)
#'          = 2 + 3 + 3 = 8
#'
#' Given a non-negative whole number `n`, return the first `n + 1` numbers of
#' the Tribonacci sequence, that is, the terms of index 0 to `n`.
#'
#' @param n A non-negative whole number.
#' @return A numeric vector of length `n + 1`.
#' @examples
#' tri(3)  # c(1, 3, 2, 8)
tri <- function(n) {
  result <- numeric(n + 1)
  for (i in 0:n) {
    # The term of index i is stored at position i + 1.
    result[i + 1] <- if (i == 1) {
      3
    } else if (i %% 2 == 0) {
      1 + i / 2
    } else {
      # The next term has an even index, so it has a closed form.
      result[i] + result[i - 1] + 1 + (i + 1) / 2
    }
  }
  result
}
