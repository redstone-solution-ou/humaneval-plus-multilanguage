#' Space-delimited sequence of numbers
#'
#' Return a string containing space-delimited numbers starting from 0 up to
#' `n` inclusive.
#'
#' @param n A single non-negative whole number.
#' @return A single character string.
#'
#' @examples
#' string_sequence(0)
#' # [1] "0"
#' string_sequence(5)
#' # [1] "0 1 2 3 4 5"
string_sequence <- function(n) {
  paste(0:n, collapse = " ")
}
