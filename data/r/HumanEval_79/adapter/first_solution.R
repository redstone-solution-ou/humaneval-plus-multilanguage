#' Convert a decimal number to a formatted binary string
#'
#' You will be given a number in decimal form and your task is to convert it to
#' binary format. The function should return a string, with each character
#' representing a binary digit. Each character in the string will be "0" or "1".
#'
#' There will be an extra couple of characters "db" at the beginning and at the
#' end of the string. The extra characters are there to help with the format.
#'
#' @param decimal A non-negative whole number, stored as a double (at most 2^53).
#' @return A single character string.
#'
#' @examples
#' decimal_to_binary(15)   # returns "db1111db"
#' decimal_to_binary(32)   # returns "db100000db"
decimal_to_binary <- function(decimal) {
  if (decimal == 0) {
    return("db0db")
  }
  digits <- character(0)
  while (decimal > 0) {
    digits <- c(if (decimal %% 2 == 1) "1" else "0", digits)
    decimal <- decimal %/% 2
  }
  paste0("db", paste(digits, collapse = ""), "db")
}
