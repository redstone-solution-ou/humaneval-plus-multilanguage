#' Sort every third element of a vector
#'
#' Takes a numeric vector `l` and returns a vector of the same length that is
#' identical to `l` except at positions 1, 4, 7, ... (every third element,
#' starting with the first). The values at those positions are the values of
#' `l` at the same positions, but sorted in increasing order.
#'
#' @param l A numeric vector, possibly empty.
#' @return A numeric vector of the same length as `l`.
#'
#' @examples
#' sort_third(c(1, 2, 3))
#' # [1] 1 2 3
#' sort_third(c(5, 6, 3, 4, 8, 9, 2))
#' # [1] 2 6 3 4 8 9 5
sort_third <- function(l) {
  third <- seq_along(l) %% 3 == 1
  l[third] <- sort(l[third])
  l
}
