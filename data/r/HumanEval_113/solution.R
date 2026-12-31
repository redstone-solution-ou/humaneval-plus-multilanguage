#' Count the odd digits in each string
#'
#' Given a character vector in which each string consists of only digits,
#' return a character vector of the same length. Element i of the output is
#' the sentence "the number of odd elements in the string i of the input."
#' in which every letter "i" that stands for a count (see the examples) is
#' replaced by the number of odd digits in the i-th string of the input.
#'
#' @param lst A character vector of strings of digits, possibly empty.
#' @return A character vector with one sentence for each string of `lst`
#'   (`character(0)` if `lst` is empty).
#'
#' @examples
#' odd_count("1234567")
#' # [1] "the number of odd elements 4n the str4ng 4 of the 4nput."
#' odd_count(c("3", "11111111"))
#' # [1] "the number of odd elements 1n the str1ng 1 of the 1nput."
#' # [2] "the number of odd elements 8n the str8ng 8 of the 8nput."
odd_count <- function(lst) {
  n <- nchar(gsub("[^13579]", "", lst))
  sprintf(
    "the number of odd elements %dn the str%dng %d of the %dnput.",
    n, n, n, n
  )
}
