check <- function(c, n, expected) {
  result <- fibfib(n)
  ok <- is.numeric(result) && length(result) == 1L && isTRUE(result[[1]] == expected)
  if (!ok) {
    shown <- paste(deparse(result, control = "digits17"), collapse = " ")
    stop(sprintf("case %d: got %s, expected %.0f", c, shown, expected))
  }
  invisible(NULL)
}
