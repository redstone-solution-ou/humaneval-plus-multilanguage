check <- function(c, number, expected) {
  result <- truncate_number(number)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c),
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
