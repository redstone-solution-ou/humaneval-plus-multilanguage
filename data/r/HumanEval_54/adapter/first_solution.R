#' Check if two words have the same characters.
#'
#' @param s0 A character string.
#' @param s1 A character string.
#' @return `TRUE` if both words have the same characters, `FALSE` otherwise.
#'
#' @examples
#' same_chars("eabcdzzzz", "dddzzzzzzzddeddabc")
#' # TRUE
#' same_chars("abcd", "dddddddabc")
#' # TRUE
#' same_chars("dddddddabc", "abcd")
#' # TRUE
#' same_chars("eabcd", "dddddddabc")
#' # FALSE
#' same_chars("abcd", "dddddddabce")
#' # FALSE
#' same_chars("eabcdzzzz", "dddzzzzzzzddddabc")
#' # FALSE
same_chars <- function(s0, s1) {
  setequal(utf8ToInt(s0), utf8ToInt(s1))
}
