# TRUE if v has the integer type, or is a whole double that is too large for it.
is_integer_number <- function(v) {
  if (is.integer(v)) {
    return(!is.na(v))
  }
  is.double(v) && is.finite(v) && v == trunc(v) &&
    abs(v) > .Machine$integer.max && abs(v) <= 2^53
}

# TRUE if a + b is exactly total. The subtraction rejects a sum that was
# rounded to 2^53.
is_exact_sum <- function(a, b, total) {
  a + b == total && total - a == b
}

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
  if (!is_integer_number(x) || !is_integer_number(y) || !is_integer_number(z)) {
    return(FALSE)
  }
  # Use doubles, so that the sums do not overflow the integer type.
  x <- as.double(x)
  y <- as.double(y)
  z <- as.double(z)
  is_exact_sum(x, y, z) || is_exact_sum(x, z, y) || is_exact_sum(y, z, x)
}
