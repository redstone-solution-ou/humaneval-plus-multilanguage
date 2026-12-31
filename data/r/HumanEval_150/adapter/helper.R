check <- function(c, n, x, y, expected) {
  result <- x_or_y(n, x, y)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: x_or_y(%s, %s, %s) returned %s, expected %s",
      as.integer(c),
      format(n, digits = 17), format(x, digits = 17), format(y, digits = 17),
      paste(deparse(result), collapse = " "),
      format(expected, digits = 17)
    ))
  }
  invisible(NULL)
}
