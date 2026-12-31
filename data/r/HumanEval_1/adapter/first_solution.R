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
  chars <- strsplit(paren_string, "", fixed = TRUE)[[1]]
  chars <- chars[chars %in% c("(", ")")]
  if (length(chars) == 0L) {
    return(character(0))
  }
  depth <- cumsum(ifelse(chars == "(", 1L, -1L))
  ends <- which(depth == 0L & chars == ")")
  if (length(ends) == 0L) {
    return(character(0))
  }
  starts <- c(1L, ends[-length(ends)] + 1L)
  vapply(
    seq_along(ends),
    function(i) paste(chars[starts[i]:ends[i]], collapse = ""),
    character(1)
  )
}
