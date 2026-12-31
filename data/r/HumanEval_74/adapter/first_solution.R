#' Pick the character vector with fewer characters in total
#'
#' Accepts two character vectors and returns the one whose strings have the
#' smaller total number of characters. If both vectors have the same total
#' number of characters, returns the first one.
#'
#' The strings are UTF-8 text and may contain non-ASCII characters. A character
#' is a Unicode code point, not a byte or a UTF-16 unit.
#'
#' @param lst1 A character vector, possibly empty.
#' @param lst2 A character vector, possibly empty.
#' @return `lst1` or `lst2`, unchanged: a character vector (`character(0)` if
#'   the chosen vector is empty).
#'
#' @examples
#' total_match(character(0), character(0))
#' # character(0)
#' total_match(c("hi", "admin"), c("hI", "Hi"))
#' # c("hI", "Hi")
#' total_match(c("hi", "admin"), c("hi", "hi", "admin", "project"))
#' # c("hi", "admin")
#' total_match(c("hi", "admin"), c("hI", "hi", "hi"))
#' # c("hI", "hi", "hi")
#' total_match(c("4"), c("1", "2", "3", "4", "5"))
#' # c("4")
total_match <- function(lst1, lst2) {
  total1 <- sum(nchar(lst1, type = "chars"))
  total2 <- sum(nchar(lst2, type = "chars"))
  if (total1 <= total2) lst1 else lst2
}
