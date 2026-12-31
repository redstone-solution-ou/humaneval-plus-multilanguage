# Primality test by trial division with the odd numbers up to sqrt(n).
is_prime <- function(n) {
  if (n < 2) return(FALSE)
  if (n < 4) return(TRUE)
  if (n %% 2 == 0) return(FALSE)
  if (n < 9) return(TRUE)
  all(n %% seq(3, floor(sqrt(n)), by = 2) != 0)
}

# Sum of the decimal digits of a non-negative whole number.
digit_sum <- function(n) {
  total <- 0
  while (n > 0) {
    digit <- n %% 10
    total <- total + digit
    n <- (n - digit) / 10
  }
  total
}

#' Digit sum of the largest prime
#'
#' Given a vector of integers, find the largest prime value and return the
#' sum of its digits.
#'
#' @param lst A numeric vector of whole numbers (doubles, as the values may
#'   exceed the range of R's integer type). It contains at least one prime.
#' @return A single number: the sum of the decimal digits of the largest prime
#'   in `lst`.
#'
#' @examples
#' skjkasdkd(c(0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3))  # 10
#' skjkasdkd(c(1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1))  # 25
#' skjkasdkd(c(1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3))  # 13
#' skjkasdkd(c(0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6))  # 11
#' skjkasdkd(c(0, 81, 12, 3, 1, 21))  # 3
#' skjkasdkd(c(0, 8, 1, 2, 1, 7))  # 7
skjkasdkd <- function(lst) {
  for (n in sort(unique(lst), decreasing = TRUE)) {
    if (is_prime(n)) return(digit_sum(n))
  }
  stop("`lst` must contain at least one prime")
}
