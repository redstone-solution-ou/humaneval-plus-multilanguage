#' Change the numerical base of a number
#'
#' Converts the non-negative whole number `x` to base `base` and returns its
#' representation as a string.
#'
#' @param x A non-negative whole number.
#' @param base The target base, a whole number from 2 to 9.
#' @return A character string with the digits of `x` in base `base`.
#'
#' @examples
#' change_base(8, 3)
#' # "22"
#' change_base(8, 2)
#' # "1000"
#' change_base(7, 2)
#' # "111"
change_base <- function(x, base) {
  if (x == 0) {
    return("0")
  }
  digits <- character(0)
  while (x > 0) {
    digits <- c(as.character(x %% base), digits)
    x <- x %/% base
  }
  paste(digits, collapse = "")
}
