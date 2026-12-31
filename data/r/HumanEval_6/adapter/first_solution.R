#' Maximum nesting depth of each group of parentheses
#'
#' The input is a string that holds multiple groups of nested parentheses,
#' separated by spaces. For each group, find the deepest level of nesting of
#' the parentheses. For example, `(()())` has a maximum of two levels of
#' nesting, while `((()))` has three.
#'
#' @param paren_string A character string with groups of balanced parentheses
#'   separated by spaces.
#' @return An integer vector with the maximum nesting depth of each group, in
#'   order (`integer(0)` if the string has no groups).
#'
#' @examples
#' parse_nested_parens("(()()) ((())) () ((())()())")
#' # [1] 2 3 1 3
parse_nested_parens <- function(paren_string) {
  groups <- strsplit(paren_string, " ", fixed = TRUE)[[1]]
  groups <- groups[nzchar(groups)]
  vapply(groups, max_depth, integer(1), USE.NAMES = FALSE)
}

# Deepest level of nesting in a single group of parentheses.
max_depth <- function(group) {
  chars <- strsplit(group, "", fixed = TRUE)[[1]]
  steps <- (chars == "(") - (chars == ")")
  max(0L, cumsum(steps))
}
