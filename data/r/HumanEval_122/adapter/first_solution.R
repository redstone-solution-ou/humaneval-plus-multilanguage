#' Sum of the elements with at most two digits
#'
#' Given a non-empty vector of integers `arr` and an integer `k`, return
#' the sum of the elements with at most two digits from the first `k`
#' elements of `arr`. The minus sign of a negative number is not a digit.
#'
#' Constraints:
#'   1. 1 <= length(arr) <= 100
#'   2. 1 <= k <= length(arr)
#'
#' @param arr A non-empty numeric vector of whole numbers.
#' @param k A whole number, the count of leading elements to consider.
#' @return A single number, the sum of the selected elements.
#'
#' @examples
#' add_elements(c(111, 21, 3, 4000, 5, 6, 7, 8, 9), 4)  # 24, the sum of 21 + 3
add_elements <- function(arr, k) {
  first <- arr[seq_len(k)]
  sum(first[abs(first) <= 99])
}
