#' Return only the positive numbers in a vector
#'
#' The positive numbers are kept in their original order. Zero is not positive.
#'
#' @param x A numeric vector, possibly empty.
#' @return A numeric vector with the positive elements of `x`, or `numeric(0)`
#'   if there are none.
#' @examples
#' get_positive(c(-1, 2, -4, 5, 6))
#' # [1] 2 5 6
#' get_positive(c(5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10))
#' # [1]   5   3   2   3   9 123   1
get_positive <- function(x) {
  stop("not implemented")
}
