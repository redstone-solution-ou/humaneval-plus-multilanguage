#' Swap the case of the letters of a string, or reverse the string
#'
#' Every character of `s` that is a letter has its case reversed, from lower
#' to upper or vice versa; every other character is kept as it is.
#' If the string contains no letters, the whole string is reversed instead.
#'
#' The string is UTF-8 and may hold non-ASCII text. A character is a Unicode
#' code point, not a byte or a UTF-16 unit. A letter is any character of the
#' Unicode general category L, so a letter without case (for example a CJK
#' ideograph) counts as a letter and is kept as it is. Each letter is converted
#' on its own, with the full Unicode case mapping, which may give several
#' characters: for example, "\u00df" (sharp s) becomes "SS".
#'
#' @param s A single character string, possibly empty.
#' @return A single character string.
#'
#' @examples
#' solve("1234")  # "4321"
#' solve("ab")    # "AB"
#' solve("#a@C")  # "#A@c"
solve <- function(s) {
  stop("not implemented")
}
