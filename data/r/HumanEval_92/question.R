#' Check whether one of three integers is the sum of the other two
#'
#' Takes 3 numbers. Returns `TRUE` if one of the numbers is equal to the sum
#' of the other two, and all the numbers are integers. Returns `FALSE` in any
#' other case.
#'
#' What counts as an integer depends on the type of the number, not only on
#' its value:
#' * a value of type integer, such as `3L`, is an integer;
#' * a double in the range of the integer type is not an integer, even when it
#'   is whole: `3.0` is not an integer;
#' * a whole double outside the range of the integer type (magnitude above
#'   `.Machine$integer.max`, and at most 2^53) is an integer, because R has no
#'   other way to store it.
#'
#' The sums must be exact: they must not overflow the integer type.
#'
#' @param x,y,z Single numbers, of type integer or double.
#' @return `TRUE` or `FALSE`.
#'
#' @examples
#' any_int(5L, 2L, 7L)     # TRUE
#' any_int(3L, 2L, 2L)     # FALSE
#' any_int(3L, -2L, 1L)    # TRUE
#' any_int(3.6, -2.2, 2L)  # FALSE
any_int <- function(x, y, z) {
  stop("not implemented")
}
