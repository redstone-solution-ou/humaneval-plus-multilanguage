#' Check whether three side lengths form a right-angled triangle
#'
#' A right-angled triangle is a triangle in which one angle is a right angle,
#' that is, an angle of 90 degrees. The sides can be given in any order, and
#' the lengths are compared exactly, without a tolerance.
#'
#' @param a,b,c Numeric scalars: the lengths of the three sides of a triangle.
#'
#' @return `TRUE` if the three sides form a right-angled triangle, `FALSE`
#'   otherwise.
#'
#' @examples
#' right_angle_triangle(3, 4, 5)  # TRUE
#' right_angle_triangle(1, 2, 3)  # FALSE
right_angle_triangle <- function(a, b, c) {
  a2 <- a * a
  b2 <- b * b
  c2 <- c * c
  a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2
}
