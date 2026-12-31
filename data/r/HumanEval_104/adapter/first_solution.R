#' Elements without any even digit
#'
#' Given a numeric vector `x` of positive whole numbers, return a sorted
#' vector of all elements that do not contain any even digit.
#'
#' Note: the returned vector should be sorted in increasing order.
#'
#' @param x A numeric vector of positive whole numbers (possibly empty).
#' @return A numeric vector with the selected elements in increasing order,
#'   or `numeric(0)` if there are none.
#'
#' @examples
#' unique_digits(c(15, 33, 1422, 1))
#' # [1]  1 15 33
#' unique_digits(c(152, 323, 1422, 10))
#' # numeric(0)
unique_digits <- function(x) {
  # "%.0f" writes all the digits, never scientific notation
  has_even_digit <- grepl("[02468]", sprintf("%.0f", x))
  sort(x[!has_even_digit])
}
