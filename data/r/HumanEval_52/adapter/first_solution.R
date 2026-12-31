#' Check whether all numbers are below a threshold
#'
#' @param numbers A numeric vector, possibly empty.
#' @param threshold A single number.
#' @return `TRUE` if every element of `numbers` is strictly below `threshold`,
#'   `FALSE` otherwise.
#'
#' @examples
#' below_threshold(c(1, 2, 4, 10), 100)
#' # [1] TRUE
#' below_threshold(c(1, 20, 4, 10), 5)
#' # [1] FALSE
below_threshold <- function(numbers, threshold) {
  all(numbers < threshold)
}
