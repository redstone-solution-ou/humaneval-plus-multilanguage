#' Minimum sub-array sum
#'
#' Given a numeric vector of whole numbers `nums`, find the minimum sum of any
#' non-empty sub-array (contiguous run of elements) of `nums`.
#'
#' @param nums A non-empty numeric vector of whole numbers.
#' @return A single number, the minimum sum of any non-empty sub-array.
#'
#' @examples
#' min_sub_array_sum(c(2, 3, 4, 1, 2, 4)) # 1
#' min_sub_array_sum(c(-1, -2, -3)) # -6
min_sub_array_sum <- function(nums) {
  best <- Inf
  current <- 0
  for (x in nums) {
    # Smallest sum of a sub-array that ends at x
    current <- min(current, 0) + x
    best <- min(best, current)
  }
  best
}
