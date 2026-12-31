#' Check whether a string of brackets is balanced
#'
#' @param brackets A character string made of "(" and ")".
#' @return `TRUE` if every opening bracket has a corresponding closing
#'   bracket, `FALSE` otherwise.
#'
#' @examples
#' correct_bracketing("(")
#' # FALSE
#' correct_bracketing("()")
#' # TRUE
#' correct_bracketing("(()())")
#' # TRUE
#' correct_bracketing(")(()")
#' # FALSE
correct_bracketing <- function(brackets) {
  chars <- strsplit(brackets, "", fixed = TRUE)[[1]]
  depth <- cumsum((chars == "(") - (chars == ")"))
  all(depth >= 0) && sum(chars == "(") == sum(chars == ")")
}
