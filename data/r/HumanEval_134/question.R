#' Check whether the last character of a string is a standalone letter
#'
#' Returns `TRUE` if the last character of the given string is an alphabetical
#' character (`a` to `z` or `A` to `Z`) and is not a part of a word, and
#' `FALSE` otherwise.
#'
#' Note: a "word" is a group of characters separated by spaces.
#'
#' @param txt A single character string.
#' @return A single logical value, `TRUE` or `FALSE`.
#'
#' @examples
#' check_if_last_char_is_a_letter("apple pie")   # FALSE
#' check_if_last_char_is_a_letter("apple pi e")  # TRUE
#' check_if_last_char_is_a_letter("apple pi e ") # FALSE
#' check_if_last_char_is_a_letter("")            # FALSE
check_if_last_char_is_a_letter <- function(txt) {
  stop("not implemented")
}
