#' Check whether two parenthesis strings can be joined into a good string
#'
#' You are given a character vector of two strings, both of which consist of
#' open parentheses "(" or close parentheses ")" only. Your job is to check
#' whether it is possible to concatenate the two strings in some order so that
#' the resulting string is good.
#'
#' A string is considered to be good if and only if all of its parentheses are
#' balanced. For example, the string "(())()" is good, while the string "())"
#' is not.
#'
#' @param lst A character vector of two strings.
#' @return "Yes" if there is a way to make a good string, and "No" otherwise.
#'
#' @examples
#' match_parens(c("()(", ")"))  # "Yes"
#' match_parens(c(")", ")"))    # "No"
match_parens <- function(lst) {
  if (is_balanced(paste0(lst[1], lst[2])) ||
        is_balanced(paste0(lst[2], lst[1]))) {
    "Yes"
  } else {
    "No"
  }
}

# TRUE if every parenthesis of the string `s` is matched.
is_balanced <- function(s) {
  chars <- strsplit(s, "", fixed = TRUE)[[1]]
  depth <- cumsum(ifelse(chars == "(", 1L, -1L))
  all(depth >= 0L) && sum(chars == "(") == sum(chars == ")")
}
