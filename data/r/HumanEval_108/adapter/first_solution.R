# Sum of the digits of a whole number, where the first digit carries the sign.
signed_digit_sum <- function(n) {
  rest <- abs(n)
  total <- 0
  while (rest >= 10) {
    digit <- rest %% 10
    total <- total + digit
    rest <- (rest - digit) / 10
  }
  # `rest` is now the first digit.
  if (n < 0) total - rest else total + rest
}

#' Count the numbers with a positive sum of digits
#'
#' Takes a vector of integers and returns the number of elements whose sum of
#' digits is greater than 0. If a number is negative, then its first signed
#' digit is negative: e.g. -123 has the signed digits -1, 2, and 3.
#'
#' @param arr A numeric vector of whole numbers (at most 2^53 in magnitude),
#'   possibly empty.
#' @return A single integer, the number of elements with a sum of digits > 0.
#'
#' @examples
#' count_nums(numeric(0))      # 0
#' count_nums(c(-1, 11, -11))  # 1
#' count_nums(c(1, 1, 2))      # 3
count_nums <- function(arr) {
  sum(vapply(arr, signed_digit_sum, numeric(1)) > 0)
}
