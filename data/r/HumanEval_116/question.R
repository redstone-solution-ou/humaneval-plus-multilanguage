#' Sort integers by the number of ones in their binary representation
#'
#' Sorts a vector of integers in ascending order of the number of ones in
#' their binary representation. Elements with the same number of ones are
#' sorted by their decimal value, in ascending order. For a negative integer,
#' the ones are counted in the binary representation of its absolute value.
#'
#' @param arr A numeric vector of whole numbers, possibly empty.
#' @return A numeric vector with the elements of `arr` in sorted order. An
#'   empty vector gives `numeric(0)`.
#'
#' @examples
#' sort_array(c(1, 5, 2, 3, 4))       # c(1, 2, 4, 3, 5)
#' sort_array(c(-2, -3, -4, -5, -6))  # c(-4, -2, -6, -5, -3)
#' sort_array(c(1, 0, 2, 3, 4))       # c(0, 1, 2, 4, 3)
sort_array <- function(arr) {
  stop("not implemented")
}
