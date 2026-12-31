#' Rounded average of a range, in binary
#'
#' You are given two positive integers n and m, and your task is to compute the
#' average of the integers from n through m (including n and m).
#' Round the answer to the nearest integer (a tie goes to the even integer, as
#' with `round()`) and convert that to a binary string with the prefix "0b".
#' If n is greater than m, return -1.
#'
#' @param n A positive whole number, the start of the range.
#' @param m A positive whole number, the end of the range.
#' @return A string with the binary form of the rounded average, or the number
#'   -1 if n is greater than m.
#'
#' @examples
#' rounded_avg(1, 5)    # "0b11"
#' rounded_avg(7, 5)    # -1
#' rounded_avg(10, 20)  # "0b1111"
#' rounded_avg(20, 33)  # "0b11010"
rounded_avg <- function(n, m) {
  if (n > m) {
    return(-1)
  }
  paste0("0b", to_binary(round((n + m) / 2)))
}

# Binary digits of a non-negative whole number, as a string.
to_binary <- function(x) {
  if (x == 0) {
    return("0")
  }
  digits <- character(0)
  while (x > 0) {
    digits <- c(if (x %% 2 == 1) "1" else "0", digits)
    x <- x %/% 2
  }
  paste(digits, collapse = "")
}
