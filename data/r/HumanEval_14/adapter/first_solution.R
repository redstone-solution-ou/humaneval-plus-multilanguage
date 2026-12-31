#' All prefixes of a string
#'
#' Return all the prefixes of the input string, from the shortest to the
#' longest. The empty prefix is not included, so an empty string has no
#' prefixes and gives `character(0)`.
#'
#' The string is UTF-8 text and may hold non-ASCII characters. A character is a
#' Unicode code point, not a byte or a UTF-16 unit.
#'
#' @param string A single character string.
#' @return An unnamed character vector with one element for each prefix.
#'
#' @examples
#' all_prefixes("abc")
#' #> [1] "a"   "ab"  "abc"
all_prefixes <- function(string) {
  n <- nchar(string, type = "chars")
  vapply(seq_len(n), function(i) substr(string, 1L, i), character(1))
}
