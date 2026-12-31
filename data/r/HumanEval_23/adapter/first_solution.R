#' Length of a string
#'
#' Return the length of the given string, counted in characters. A character
#' is a Unicode code point, not a byte or a UTF-16 unit.
#'
#' @param string A single character string (UTF-8). It may hold non-ASCII text.
#' @return The number of characters of `string`, as a single integer.
#'
#' @examples
#' strlen("")
#' # 0
#' strlen("abc")
#' # 3
strlen <- function(string) {
  nchar(string, type = "chars")
}
