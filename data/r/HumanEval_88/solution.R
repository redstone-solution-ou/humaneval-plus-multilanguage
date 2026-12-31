#' Sort an array according to the parity of its end values
#'
#' Given a numeric vector of non-negative integers, return a sorted copy of it.
#' The vector is sorted in ascending order if the sum of its first and last
#' values is odd, and in descending order if that sum is even.
#'
#' The given vector must not be changed.
#'
#' @param array A numeric vector of non-negative whole numbers (at most 2^53),
#'   possibly empty.
#' @return A numeric vector with the sorted values; `numeric(0)` if `array`
#'   is empty.
#'
#' @examples
#' sort_array(numeric(0))              # numeric(0)
#' sort_array(c(5))                    # 5
#' sort_array(c(2, 4, 3, 0, 1, 5))     # 0 1 2 3 4 5
#' sort_array(c(2, 4, 3, 0, 1, 5, 6))  # 6 5 4 3 2 1 0
sort_array <- function(array) {
  n <- length(array)
  if (n == 0) {
    return(numeric(0))
  }
  # Compare the parities: the sum itself could exceed 2^53 and lose precision.
  sum_is_even <- array[1] %% 2 == array[n] %% 2
  sort(array, decreasing = sum_is_even)
}
