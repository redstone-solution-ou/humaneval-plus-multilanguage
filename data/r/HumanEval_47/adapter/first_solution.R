#' Median of a numeric vector
#'
#' Returns the median of the elements of `x`: the middle value of the sorted
#' elements, or the mean of the two middle values when the number of elements
#' is even.
#'
#' @param x A non-empty numeric vector, in any order.
#' @return A single number, the median of `x`.
#'
#' @examples
#' median(c(3, 1, 2, 4, 5))
#' # [1] 3
#' median(c(-10, 4, 6, 1000, 10, 20))
#' # [1] 8
median <- function(x) {
  sorted <- sort(x)
  n <- length(sorted)
  mid <- n %/% 2
  if (n %% 2 == 1) {
    sorted[mid + 1]
  } else {
    (sorted[mid] + sorted[mid + 1]) / 2
  }
}
