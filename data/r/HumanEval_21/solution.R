#' Rescale numbers to the unit interval
#'
#' Given a numeric vector (of at least two elements), apply a linear transform
#' to that vector, such that the smallest number will become 0 and the largest
#' will become 1.
#'
#' @param numbers A numeric vector with at least two elements.
#' @return A numeric vector of the same length as `numbers`, with the rescaled
#'   values in the same order.
#' @examples
#' rescale_to_unit(c(1.0, 2.0, 3.0, 4.0, 5.0))
#' # [1] 0.00 0.25 0.50 0.75 1.00
rescale_to_unit <- function(numbers) {
  lo <- min(numbers)
  hi <- max(numbers)
  (numbers - lo) / (hi - lo)
}
