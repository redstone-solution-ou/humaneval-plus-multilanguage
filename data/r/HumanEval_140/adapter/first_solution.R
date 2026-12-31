#' Replace the spaces of a string
#'
#' Given a string `text`, replace all spaces in it with underscores, and if
#' the string has more than 2 consecutive spaces, replace each such run of
#' consecutive spaces with a single `-`.
#'
#' The string is UTF-8 and may hold non-ASCII text. A character is a Unicode
#' code point, not a byte. Only the space character (U+0020) is replaced.
#'
#' @param text A character string (a character vector of length 1).
#' @return A character string: `text` with its spaces replaced.
#' @examples
#' fix_spaces("Example")       # "Example"
#' fix_spaces("Example 1")     # "Example_1"
#' fix_spaces(" Example 2")    # "_Example_2"
#' fix_spaces(" Example   3")  # "_Example-3"
fix_spaces <- function(text) {
  text <- gsub(" {3,}", "-", text)
  gsub(" ", "_", text, fixed = TRUE)
}
