#' Sort spelled-out digits
#'
#' The input is a single string of space-delimited number words from "zero" to
#' "nine". Valid choices are "zero", "one", "two", "three", "four", "five",
#' "six", "seven", "eight" and "nine".
#'
#' @param numbers A character string of number words separated by spaces.
#' @return A character string with the number words sorted from smallest to
#'   largest, separated by spaces.
#'
#' @examples
#' sort_numbers("three one five")
#' # [1] "one three five"
sort_numbers <- function(numbers) {
  digit_words <- c(
    "zero", "one", "two", "three", "four",
    "five", "six", "seven", "eight", "nine"
  )
  words <- strsplit(numbers, " ", fixed = TRUE)[[1]]
  words <- words[nzchar(words)]
  paste(words[order(match(words, digit_words))], collapse = " ")
}
