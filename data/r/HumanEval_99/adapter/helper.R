check <- function(c, value, expected) {
  result <- closest_integer(value)
  ok <- is.numeric(result) && length(result) == 1L && isTRUE(as.vector(result == expected))
  if (!ok) {
    shown <- if (is.numeric(result) && length(result) == 1L) {
      format(result, digits = 17)
    } else {
      paste(deparse(result), collapse = " ")
    }
    stop(sprintf("case %d: got %s, expected %s", c, shown, format(expected, digits = 17)))
  }
  invisible(NULL)
}
