#' Sum of the squares of the odd integers
#'
#' Given a list of numbers, return the sum of the squares of the numbers in
#' the list that are odd. Ignore numbers that are negative or not integers.
#'
#' The list can mix integer values (such as `3L`) and double values (such as
#' `0.5`). Only values of type integer count as integers: a double is ignored,
#' even when it is a whole number (such as `3.0`).
#'
#' If the input list is empty, return 0.
#'
#' @param numbers A list of single numbers, each an integer or a double.
#' @return A single number (a double), the sum of the squares.
#'
#' @examples
#' double_the_difference(list(1L, 3L, 2L, 0L))  # 1 + 9 + 0 + 0 = 10
#' double_the_difference(list(-1L, -2L, 0L))    # 0
#' double_the_difference(list(9L, -2L))         # 81
#' double_the_difference(list(0L))              # 0
double_the_difference <- function(numbers) {
  keep <- vapply(
    numbers,
    function(x) is.integer(x) && x > 0L && x %% 2L == 1L,
    logical(1)
  )
  # Square as doubles, so that large values do not overflow.
  sum(as.numeric(unlist(numbers[keep]))^2)
}
