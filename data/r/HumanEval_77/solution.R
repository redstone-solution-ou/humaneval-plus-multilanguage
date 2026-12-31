#' Test whether an integer is a perfect cube
#'
#' Takes an integer `a` and returns `TRUE` if it is the cube of some integer
#' (positive, negative or zero), and `FALSE` otherwise.
#'
#' You may assume that the input is always valid.
#'
#' @param a A single whole number, stored as a double (at most 2^53 in
#'   magnitude).
#' @return `TRUE` if `a` is the cube of an integer, `FALSE` otherwise.
#'
#' @examples
#' is_cube(1)    # TRUE
#' is_cube(2)    # FALSE
#' is_cube(-1)   # TRUE
#' is_cube(64)   # TRUE
#' is_cube(0)    # TRUE
#' is_cube(180)  # FALSE
is_cube <- function(a) {
  n <- abs(as.numeric(a))
  root <- round(n^(1 / 3))
  root * root * root == n
}
