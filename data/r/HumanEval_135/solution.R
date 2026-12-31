#' Find the last element that is smaller than its predecessor
#'
#' Returns the largest index of an element which is not greater than or equal
#' to the element immediately preceding it. If no such element exists, returns
#' -1. The given vector will not contain duplicate values.
#'
#' Note: the returned index is zero-based, that is, the first element of `arr`
#' has index 0.
#'
#' @param arr A numeric vector without duplicate values, possibly empty.
#' @return A single integer: the zero-based index of the element, or -1.
#'
#' @examples
#' can_arrange(c(1, 2, 4, 3, 5))  # 3
#' can_arrange(c(1, 2, 3))        # -1
can_arrange <- function(arr) {
  # Position i here compares arr[i + 1] with arr[i], so i is also the
  # zero-based index of the smaller element.
  drops <- which(arr[-1] < arr[-length(arr)])
  if (length(drops) == 0) {
    return(-1L)
  }
  max(drops)
}
