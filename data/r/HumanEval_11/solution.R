#' Binary XOR of two bit strings
#'
#' The inputs are two strings `a` and `b` consisting only of 1s and 0s.
#' Performs a binary XOR on these inputs and returns the result, also as a
#' string.
#'
#' @param a A character string of 0s and 1s.
#' @param b A character string of 0s and 1s.
#' @return A character string of 0s and 1s.
#'
#' @examples
#' string_xor("010", "110")
#' # [1] "100"
string_xor <- function(a, b) {
  x <- utf8ToInt(a)
  y <- utf8ToInt(b)
  n <- seq_len(min(length(x), length(y)))
  paste(as.integer(x[n] != y[n]), collapse = "")
}
