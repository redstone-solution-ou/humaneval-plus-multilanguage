#' Count distinct characters, ignoring case
#'
#' Given a string, find out how many distinct characters (regardless of case)
#' it consists of. Two characters are the same when their lowercase forms
#' are equal.
#'
#' The string is UTF-8 and may hold non-ASCII text. A character is a Unicode
#' code point, not a byte or a UTF-16 unit.
#'
#' @param string A character string (a character vector of length 1).
#' @return The number of distinct characters, as a single integer.
#'
#' @examples
#' count_distinct_characters("xyzXYZ")
#' # 3
#' count_distinct_characters("Jerry")
#' # 4
count_distinct_characters <- function(string) {
  code_points <- utf8ToInt(enc2utf8(tolower(string)))
  length(unique(code_points))
}
