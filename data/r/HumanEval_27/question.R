#' Flip the case of a string
#'
#' For a given string, flip lowercase characters to uppercase and uppercase
#' characters to lowercase. All the other characters stay the same.
#'
#' The string is UTF-8 text that may hold non-ASCII characters. A character is
#' a Unicode code point, not a byte or a UTF-16 unit. The full Unicode case
#' mappings apply, so the result can be longer than the input: for example, the
#' uppercase of "\u00df" (sharp s) is "SS". Titlecase characters, such as
#' "\u01c5", stay the same. A capital sigma "\u03a3" at the end of a word
#' becomes the final sigma "\u03c2", and "\u03c3" elsewhere.
#'
#' @param string A character string (a character vector of length 1).
#' @return A character string: `string` with the case of its letters flipped.
#'
#' @examples
#' flip_case("Hello")
#' # [1] "hELLO"
flip_case <- function(string) {
  stop("not implemented")
}
