#' Sorted unique common elements of two vectors
#'
#' @param l1 A numeric vector, possibly empty.
#' @param l2 A numeric vector, possibly empty.
#' @return A numeric vector of the unique elements found in both `l1` and
#'   `l2`, sorted in increasing order (`numeric(0)` if there are none).
#'
#' @examples
#' common(c(1, 4, 3, 34, 653, 2, 5), c(5, 7, 1, 5, 9, 653, 121))
#' #> [1]   1   5 653
#' common(c(5, 3, 2, 8), c(3, 2))
#' #> [1] 2 3
common <- function(l1, l2) {
  sort(unique(l1[l1 %in% l2]))
}
