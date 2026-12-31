#' Find the word with the most unique characters
#'
#' Takes a character vector of different words and returns the word with the
#' maximum number of unique characters. If several words have the maximum
#' number of unique characters, returns the one that comes first in
#' lexicographical order (by code point, regardless of the locale).
#'
#' @param words A character vector of words.
#' @return A single string: the selected word.
#'
#' @examples
#' find_max(c("name", "of", "string"))  # "string"
#' find_max(c("name", "enam", "game"))  # "enam"
#' find_max(c("aaaaaaa", "bb", "cc"))   # "aaaaaaa"
find_max <- function(words) {
  stop("not implemented")
}
