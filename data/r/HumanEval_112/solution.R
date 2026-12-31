#' Reverse delete
#'
#' Given two strings `s` and `c`, delete all the characters of `s` that are
#' equal to any character of `c`, then check whether the resulting string is a
#' palindrome.
#'
#' A string is called a palindrome if it reads the same backward as forward.
#'
#' @param s A character string.
#' @param c A character string that holds the characters to delete from `s`.
#' @return An unnamed list of two elements: the resulting string, and `TRUE` or
#'   `FALSE` for the palindrome check.
#'
#' @examples
#' reverse_delete("abcde", "ae")      # list("bcd", FALSE)
#' reverse_delete("abcdef", "b")      # list("acdef", FALSE)
#' reverse_delete("abcdedcba", "ab")  # list("cdedc", TRUE)
reverse_delete <- function(s, c) {
  codes <- utf8ToInt(s)
  kept <- codes[!(codes %in% utf8ToInt(c))]
  list(intToUtf8(kept), all(kept == rev(kept)))
}
