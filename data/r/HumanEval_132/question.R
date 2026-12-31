#' Detect nested square brackets
#'
#' Takes a string that contains only square brackets. Returns `TRUE` if and
#' only if there is a valid subsequence of brackets in which at least one
#' bracket is nested.
#'
#' @param string A character string (length-one character vector) that contains
#'   only the characters `[` and `]`.
#' @return A single logical value, `TRUE` or `FALSE`.
#'
#' @examples
#' is_nested("[[]]")            # TRUE
#' is_nested("[]]]]]]][[[[[]")  # FALSE
#' is_nested("[][]")            # FALSE
#' is_nested("[]")              # FALSE
#' is_nested("[[][]]")          # TRUE
#' is_nested("[[]][[")          # TRUE
is_nested <- function(string) {
  stop("not implemented")
}
