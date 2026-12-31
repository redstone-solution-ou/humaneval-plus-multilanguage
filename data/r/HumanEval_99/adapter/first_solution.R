#' Closest integer to a number given as a string
#'
#' Takes a string representing a number and returns the closest integer to it.
#' If the number is equidistant from two integers, it is rounded away from
#' zero.
#'
#' Rounding away from zero means that if the given number is equidistant from
#' two integers, the one to return is the one that is the farthest from zero.
#' For example, `closest_integer("14.5")` should return 15 and
#' `closest_integer("-14.5")` should return -15.
#'
#' @param value A character string representing a number.
#' @return The closest integer, as a whole number of type double.
#'
#' @examples
#' closest_integer("10")
#' # 10
#' closest_integer("15.3")
#' # 15
closest_integer <- function(value) {
  pattern <- "^([+-]?)([0-9]*)[.]?([0-9]*)([eE]([+-]?[0-9]+))?$"
  text <- trimws(value)
  parts <- regmatches(text, regexec(pattern, text))[[1]]
  if (length(parts) == 0) {
    stop("'value' does not represent a number")
  }

  # Work on the decimal digits, so that no precision is lost before rounding.
  digits <- paste0(parts[3], parts[4])
  if (!nzchar(digits)) {
    stop("'value' does not represent a number")
  }
  exponent <- if (nzchar(parts[6])) as.numeric(parts[6]) else 0
  point <- nchar(parts[3]) + exponent
  if (point < 0 || !grepl("[1-9]", digits)) {
    return(0)
  }

  digits <- paste0(digits, strrep("0", max(0, point - nchar(digits))))
  whole <- substr(digits, 1, point)
  next_digit <- substr(digits, point + 1, point + 1)

  magnitude <- if (nzchar(whole)) as.numeric(whole) else 0
  if (next_digit %in% c("5", "6", "7", "8", "9")) {
    magnitude <- magnitude + 1
  }
  if (parts[2] == "-" && magnitude > 0) -magnitude else magnitude
}
