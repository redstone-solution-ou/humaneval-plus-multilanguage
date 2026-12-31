#' Filter a character vector, keeping only the strings that contain a given
#' substring
#'
#' The substring is matched literally (not as a regular expression), and the
#' kept strings stay in their original order.
#'
#' @param strings A character vector, possibly empty.
#' @param substring A single string to look for.
#' @return A character vector with the elements of `strings` that contain
#'   `substring`, or `character(0)` if there are none.
#'
#' @examples
#' filter_by_substring(character(0), "a")
#' # character(0)
#' filter_by_substring(c("abc", "bacd", "cde", "array"), "a")
#' # [1] "abc"   "bacd"  "array"
filter_by_substring <- function(strings, substring) {
  strings[grepl(substring, strings, fixed = TRUE)]
}
