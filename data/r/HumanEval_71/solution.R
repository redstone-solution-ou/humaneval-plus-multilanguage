#' Area of a triangle from its side lengths
#'
#' Given the lengths of the three sides of a triangle, return the area of the
#' triangle rounded to 2 decimal places if the three sides form a valid
#' triangle. Otherwise return -1.
#'
#' Three sides make a valid triangle when the sum of any two sides is greater
#' than the third side.
#'
#' @param a,b,c Numeric scalars, the lengths of the three sides.
#' @return A numeric scalar: the area rounded to 2 decimal places, or -1 if
#'   the sides do not form a valid triangle.
#' @examples
#' triangle_area(3, 4, 5)   # 6
#' triangle_area(1, 2, 10)  # -1
triangle_area <- function(a, b, c) {
  if (a + b <= c || a + c <= b || b + c <= a) {
    return(-1)
  }
  s <- (a + b + c) / 2
  round(sqrt(s * (s - a) * (s - b) * (s - c)), 2)
}
