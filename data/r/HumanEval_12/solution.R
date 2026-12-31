#' Longest string of a character vector
#'
#' Out of a character vector of strings, return the longest one. Return the
#' first one in case of multiple strings of the same length. Return `NULL` in
#' case the input vector is empty.
#'
#' The length of a string is its number of characters, where a character is a
#' Unicode code point (not a byte or a UTF-16 unit).
#'
#' @param strings A character vector (UTF-8), possibly empty.
#' @return A single string, or `NULL` if `strings` is empty.
#'
#' @examples
#' longest(character(0))
#' # NULL
#' longest(c("a", "b", "c"))
#' # "a"
#' longest(c("a", "bb", "ccc"))
#' # "ccc"
longest <- function(strings) {
  if (length(strings) == 0L) {
    return(NULL)
  }
  # which.max() returns the index of the first maximum.
  strings[[which.max(nchar(strings, type = "chars"))]]
}
