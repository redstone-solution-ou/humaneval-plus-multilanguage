# Sum of the digits of a whole number; the leading digit carries the sign.
signed_digit_sum <- function(n) {
  digits <- utf8ToInt(sprintf("%.0f", abs(n))) - 48L
  if (n < 0) {
    digits[1] <- -digits[1]
  }
  sum(digits)
}

#' Order numbers by the sum of their digits
#'
#' Sorts a vector of whole numbers in ascending order according to the sum of
#' their digits. If several items have the same sum of digits, they keep the
#' order of their positions in the original vector.
#'
#' The leading digit of a negative number counts as negative: the sum of the
#' digits of -12 is -1 + 2 = 1.
#'
#' @param nums A numeric vector of whole numbers, possibly empty.
#' @return A numeric vector with the items of `nums` in sorted order.
#'
#' @examples
#' order_by_points(c(1, 11, -1, -11, -12))  # c(-1, -11, 1, -12, 11)
#' order_by_points(numeric(0))              # numeric(0)
order_by_points <- function(nums) {
  sums <- vapply(nums, signed_digit_sum, integer(1))
  # order() leaves ties in their original order.
  nums[order(sums)]
}
