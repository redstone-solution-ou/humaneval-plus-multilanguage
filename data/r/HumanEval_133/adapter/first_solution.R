#' Sum of squared ceilings
#'
#' Rounds each element of a numeric vector up to the nearest integer (its
#' ceiling), then returns the sum of the squares of the rounded values.
#'
#' @param numbers A numeric vector, possibly empty.
#' @return A single number: the sum of the squared ceilings (0 for an empty
#'   vector).
#'
#' @examples
#' sum_squares(c(1, 2, 3))      # 14
#' sum_squares(c(1, 4, 9))      # 98
#' sum_squares(c(1, 3, 5, 7))   # 84
#' sum_squares(c(1.4, 4.2, 0))  # 29
#' sum_squares(c(-2.4, 1, 1))   # 6
sum_squares <- function(numbers) {
  sum(ceiling(numbers)^2)
}
