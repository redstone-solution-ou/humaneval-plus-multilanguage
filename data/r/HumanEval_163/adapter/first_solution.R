#' Even digits between two integers
#'
#' Given two positive integers `a` and `b`, return the even digits between
#' `a` and `b`, in ascending order.
#'
#' @param a A positive whole number.
#' @param b A positive whole number. It may be smaller than `a`.
#' @return A numeric vector of the even digits between `a` and `b`
#'   (both included), in ascending order, or `numeric(0)` if there are none.
#'
#' @examples
#' generate_integers(2, 8)    # c(2, 4, 6, 8)
#' generate_integers(8, 2)    # c(2, 4, 6, 8)
#' generate_integers(10, 14)  # numeric(0)
generate_integers <- function(a, b) {
  digits <- c(2, 4, 6, 8)
  digits[digits >= min(a, b) & digits <= max(a, b)]
}
