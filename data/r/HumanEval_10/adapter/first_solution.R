#' Test if a given string is a palindrome.
#'
#' @param string A character string.
#' @return `TRUE` if `string` is a palindrome, `FALSE` otherwise.
is_palindrome <- function(string) {
  codes <- utf8ToInt(string)
  identical(codes, rev(codes))
}

#' Find the shortest palindrome that begins with a supplied string.
#'
#' The algorithm idea is simple:
#' - Find the longest suffix of the supplied string that is a palindrome.
#' - Append to the end of the string the reverse of the prefix that comes
#'   before the palindromic suffix.
#'
#' @param string A character string.
#' @return A character string, the shortest palindrome that begins with
#'   `string`.
#' @examples
#' make_palindrome("")
#' # [1] ""
#' make_palindrome("cat")
#' # [1] "catac"
#' make_palindrome("cata")
#' # [1] "catac"
make_palindrome <- function(string) {
  if (!nzchar(string)) {
    return("")
  }
  n <- nchar(string)
  start <- 1L
  while (!is_palindrome(substr(string, start, n))) {
    start <- start + 1L
  }
  prefix <- utf8ToInt(string)[seq_len(start - 1L)]
  paste0(string, intToUtf8(rev(prefix)))
}
