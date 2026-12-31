#' Check whether a string is a palindrome
#'
#' A palindrome reads the same forwards and backwards, character by character.
#'
#' @param text A single character string (UTF-8).
#' @return `TRUE` if `text` is a palindrome, `FALSE` otherwise.
#'
#' @examples
#' is_palindrome("")
#' # TRUE
#' is_palindrome("aba")
#' # TRUE
#' is_palindrome("aaaaa")
#' # TRUE
#' is_palindrome("zbcd")
#' # FALSE
is_palindrome <- function(text) {
  code_points <- utf8ToInt(enc2utf8(text))
  all(code_points == rev(code_points))
}
