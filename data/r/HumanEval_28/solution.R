#' Concatenate a character vector into a single string
#'
#' The strings are UTF-8 text and may hold non-ASCII characters. A character
#' is a Unicode code point, not a byte or a UTF-16 unit.
#'
#' @param strings A character vector, possibly empty (`character(0)`).
#' @return A single string (a character vector of length 1): the elements of
#'   `strings` joined in order, with no separator. It is `""` when `strings`
#'   is empty.
#'
#' @examples
#' concatenate(character(0))
#' # ""
#' concatenate(c("a", "b", "c"))
#' # "abc"
concatenate <- function(strings) {
  paste(strings, collapse = "")
}
