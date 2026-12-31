#' Separate groups of nested parentheses
#'
#' The input is a string containing multiple groups of nested parentheses.
#' Separate those groups into separate strings and return them, in order, as a
#' character vector. Separate groups are balanced (each open parenthesis is
#' properly closed) and not nested within each other. Ignore any spaces in the
#' input string.
#'
#' @param paren_string A single character string.
#' @return A character vector with one element per group (`character(0)` if
#'   there are no groups).
#'
#' @examples
#' separate_paren_groups("( ) (( )) (( )( ))")
#' # [1] "()"     "(())"   "(()())"
separate_paren_groups <- function(paren_string) {
  stop("not implemented")
}
