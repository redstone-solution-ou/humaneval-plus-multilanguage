#' Filter strings by prefix
#'
#' Filter a character vector, keeping only the strings that start with a given
#' prefix. The kept strings stay in their original order, and duplicates are
#' preserved.
#'
#' Strings are UTF-8 and may hold non-ASCII text. A character is a Unicode code
#' point, not a byte or a UTF-16 unit.
#'
#' @param strings A character vector, possibly empty.
#' @param prefix A single string.
#' @return An unnamed character vector with the elements of `strings` that start
#'   with `prefix`, or `character(0)` if there are none.
#'
#' @examples
#' filter_by_prefix(character(0), "a")
#' # character(0)
#' filter_by_prefix(c("abc", "bcd", "cde", "array"), "a")
#' # c("abc", "array")
filter_by_prefix <- function(strings, prefix) {
  strings[startsWith(strings, prefix)]
}
