check <- function(c, operator, operand, expected) {
  result <- do_algebra(operator, operand)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    shown <- if (is.numeric(result)) {
      paste(format(result, digits = 17), collapse = ", ")
    } else {
      paste(deparse(result), collapse = " ")
    }
    stop(sprintf("case %d: got %s, expected %s", as.integer(c), shown,
                 format(expected, digits = 17)))
  }
  invisible(NULL)
}
