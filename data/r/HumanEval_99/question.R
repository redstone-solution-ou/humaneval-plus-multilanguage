#' Closest integer to a number given as a string
#'
#' Takes a string representing a number and returns the closest integer to it.
#' If the number is equidistant from two integers, it is rounded away from
#' zero.
#'
#' Rounding away from zero means that if the given number is equidistant from
#' two integers, the one to return is the one that is the farthest from zero.
#' For example, `closest_integer("14.5")` should return 15 and
#' `closest_integer("-14.5")` should return -15.
#'
#' @param value A character string representing a number.
#' @return The closest integer, as a whole number of type double.
#'
#' @examples
#' closest_integer("10")
#' # 10
#' closest_integer("15.3")
#' # 15
closest_integer <- function(value) {
  stop("not implemented")
}
