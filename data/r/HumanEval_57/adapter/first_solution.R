#' Check whether a vector is monotonic
#'
#' Returns `TRUE` if the elements of the vector are monotonically increasing
#' or decreasing, and `FALSE` otherwise.
#'
#' @param l A numeric vector.
#' @return A single logical value.
#'
#' @examples
#' monotonic(c(1, 2, 4, 20))
#' # [1] TRUE
#' monotonic(c(1, 20, 4, 10))
#' # [1] FALSE
#' monotonic(c(4, 1, 0, -10))
#' # [1] TRUE
monotonic <- function(l) {
  !is.unsorted(l) || !is.unsorted(rev(l))
}
