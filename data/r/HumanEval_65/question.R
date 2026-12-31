#' Circular shift of the digits of an integer
#'
#' Circular shift the digits of the integer `x`: shift the digits right by
#' `shift` and return the result as a string.
#' If `shift` is greater than the number of digits, return the digits reversed.
#'
#' @param x A non-negative whole number (a double, at most 2^53).
#' @param shift A non-negative whole number (a double, at most 2^53).
#' @return A character string with the shifted digits.
#'
#' @examples
#' circular_shift(12, 1)
#' # [1] "21"
#' circular_shift(12, 2)
#' # [1] "12"
circular_shift <- function(x, shift) {
  stop("not implemented")
}
