#' Count the vowels in a word
#'
#' Takes a string representing a word as input and returns the number of
#' vowels in the string. Vowels in this case are "a", "e", "i", "o" and "u",
#' in lower or upper case. Here, "y" is also a vowel, but only when it is at
#' the end of the given word.
#'
#' @param s A character string (a character vector of length 1).
#' @return The number of vowels in `s`, as a single integer.
#'
#' @examples
#' vowels_count("abcde")
#' # [1] 2
#' vowels_count("ACEDY")
#' # [1] 3
vowels_count <- function(s) {
  vowels <- c("a", "e", "i", "o", "u", "A", "E", "I", "O", "U")
  chars <- strsplit(s, "")[[1]]
  ends_with_y <- endsWith(s, "y") || endsWith(s, "Y")
  sum(chars %in% vowels) + as.integer(ends_with_y)
}
