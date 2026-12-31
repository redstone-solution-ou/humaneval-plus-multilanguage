check <- function(c, x, y, expected) {
  result <- choose_num(x, y)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: choose_num returned %s, expected %s",
      c,
      paste(deparse(result, control = "digits17"), collapse = " "),
      paste(deparse(expected, control = "digits17"), collapse = " ")
    ))
  }
  invisible(NULL)
}
