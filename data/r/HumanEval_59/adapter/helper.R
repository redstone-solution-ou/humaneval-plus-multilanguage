check <- function(c, n, expected) {
  result <- largest_prime_factor(n)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result, control = "digits17"), collapse = " "),
      paste(deparse(expected, control = "digits17"), collapse = " ")
    ))
  }
  invisible(NULL)
}
