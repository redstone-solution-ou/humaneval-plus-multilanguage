#' Check for close elements
#'
#' Check if, in a given numeric vector, any two numbers are closer to each
#' other than a given threshold.
#'
#' @param numbers A numeric vector (possibly empty).
#' @param threshold A single number: the distance threshold.
#' @return `TRUE` if the distance between two elements at different positions
#'   is strictly less than `threshold`, `FALSE` otherwise.
#' @examples
#' has_close_elements(c(1.0, 2.0, 3.0), 0.5)
#' # [1] FALSE
#' has_close_elements(c(1.0, 2.8, 3.0, 4.0, 5.0, 2.0), 0.3)
#' # [1] TRUE
has_close_elements <- function(numbers, threshold) {
  # The closest pair is always adjacent in sorted order.
  any(diff(sort(numbers)) < threshold, na.rm = TRUE)
}
