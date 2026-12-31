#' Count the digit 7 in multiples of 11 or 13
#'
#' Returns the number of times the digit 7 appears in the positive integers
#' less than `n` which are divisible by 11 or 13.
#'
#' @param n A single whole number, the exclusive upper bound.
#' @return A single whole number, the count of the digit 7.
#'
#' @examples
#' fizz_buzz(50)
#' #> [1] 0
#' fizz_buzz(78)
#' #> [1] 2
#' fizz_buzz(79)
#' #> [1] 3
fizz_buzz <- function(n) {
  x <- seq_len(max(n - 1, 0))
  x <- x[x %% 11 == 0 | x %% 13 == 0]
  count <- 0
  while (any(x > 0)) {
    count <- count + sum(x %% 10 == 7)
    x <- x %/% 10
  }
  count
}
