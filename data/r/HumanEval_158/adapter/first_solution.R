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
  unique_counts <- vapply(
    words,
    function(word) length(unique(utf8ToInt(word))),
    integer(1),
    USE.NAMES = FALSE
  )
  candidates <- words[unique_counts == max(unique_counts)]
  # The radix method always sorts strings in the C locale.
  sort(candidates, method = "radix")[1]
}
