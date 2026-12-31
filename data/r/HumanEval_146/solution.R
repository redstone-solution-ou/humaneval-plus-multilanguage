#' Count the special numbers of a vector
#'
#' Counts the elements of `nums` that are greater than 10 and whose first and
#' last digits are both odd (1, 3, 5, 7, 9).
#'
#' @param nums A numeric vector of whole numbers, possibly empty.
#' @return A single whole number: the count of the elements that satisfy the
#'   condition.
#'
#' @examples
#' special_filter(c(15, -73, 14, -15))          # 1
#' special_filter(c(33, -2, -3, 45, 21, 109))   # 2
special_filter <- function(nums) {
  candidates <- nums[nums > 10]
  last_digit <- candidates %% 10
  first_digit <- candidates
  while (any(first_digit >= 10)) {
    first_digit <- ifelse(first_digit >= 10, first_digit %/% 10, first_digit)
  }
  sum(first_digit %% 2 == 1 & last_digit %% 2 == 1)
}
