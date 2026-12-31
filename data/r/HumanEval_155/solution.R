#' Count the even and odd decimal digits of an integer
#'
#' Given an integer, return a vector that has the number of even and odd
#' digits, respectively. The sign of the number is ignored.
#'
#' @param num A single whole number (a double of at most 2^53 in magnitude).
#' @return An integer vector of length 2: the number of even digits, then the
#'   number of odd digits.
#'
#' @examples
#' even_odd_count(-12)  # c(1L, 1L)
#' even_odd_count(123)  # c(1L, 2L)
even_odd_count <- function(num) {
  digits <- utf8ToInt(sprintf("%.0f", abs(num))) - utf8ToInt("0")
  odd <- sum(digits %% 2L == 1L)
  c(length(digits) - odd, odd)
}
