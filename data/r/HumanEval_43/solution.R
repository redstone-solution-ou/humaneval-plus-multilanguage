#' Check whether two elements of a vector sum to zero
#'
#' @param numbers A numeric vector of whole numbers, possibly empty.
#' @return `TRUE` if there are two distinct elements (elements at two different
#'   positions) in `numbers` that sum to zero, and `FALSE` otherwise.
#'
#' @examples
#' pairs_sum_to_zero(c(1, 3, 5, 0))
#' # FALSE
#' pairs_sum_to_zero(c(1, 3, -2, 1))
#' # FALSE
#' pairs_sum_to_zero(c(1, 2, 3, 7))
#' # FALSE
#' pairs_sum_to_zero(c(2, 4, -5, 3, 5, 7))
#' # TRUE
#' pairs_sum_to_zero(c(1))
#' # FALSE
pairs_sum_to_zero <- function(numbers) {
  # Zero is its own opposite, so it has to appear at least twice.
  if (sum(numbers == 0) >= 2) {
    return(TRUE)
  }
  positives <- numbers[numbers > 0]
  any(-positives %in% numbers)
}
