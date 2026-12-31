#' Check whether three elements of a vector sum to zero
#'
#' Takes a numeric vector of whole numbers and determines whether it has
#' three distinct elements (elements at three different positions) that
#' sum to zero.
#'
#' @param l A numeric vector of whole numbers, possibly empty.
#' @return `TRUE` if there are three distinct elements in `l` that sum to
#'   zero, and `FALSE` otherwise.
#'
#' @examples
#' triples_sum_to_zero(c(1, 3, 5, 0))
#' # [1] FALSE
#' triples_sum_to_zero(c(1, 3, -2, 1))
#' # [1] TRUE
#' triples_sum_to_zero(c(1, 2, 3, 7))
#' # [1] FALSE
#' triples_sum_to_zero(c(2, 4, -5, 3, 9, 7))
#' # [1] TRUE
#' triples_sum_to_zero(c(1))
#' # [1] FALSE
triples_sum_to_zero <- function(l) {
  stop("not implemented")
}
