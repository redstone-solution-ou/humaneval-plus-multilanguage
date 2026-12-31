#' Convert an integer to a lowercase roman numeral
#'
#' Given a positive integer, obtain its roman numeral equivalent as a string,
#' and return it in lowercase.
#'
#' @param number A single whole number, with 1 <= number <= 1000.
#' @return A single character string: the roman numeral in lowercase.
#'
#' @examples
#' int_to_mini_roman(19)   # "xix"
#' int_to_mini_roman(152)  # "clii"
#' int_to_mini_roman(426)  # "cdxxvi"
int_to_mini_roman <- function(number) {
  values <- c(1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1)
  symbols <- c("m", "cm", "d", "cd", "c", "xc", "l", "xl", "x", "ix", "v",
               "iv", "i")
  result <- ""
  for (i in seq_along(values)) {
    count <- number %/% values[i]
    result <- paste0(result, strrep(symbols[i], count))
    number <- number %% values[i]
  }
  result
}
