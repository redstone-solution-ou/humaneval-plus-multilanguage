check <- function(c, n, expected) {
  result <- fizz_buzz(n)
  ok <- is.numeric(result) && length(result) == 1L &&
    !is.na(result) && result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", c,
                 paste(deparse(result), collapse = " "),
                 paste(deparse(expected), collapse = " ")),
         call. = FALSE)
  }
  invisible(NULL)
}
