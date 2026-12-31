show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "digits17")), collapse = " ")
}

check <- function(c, n, expected) {
  result <- f(n)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    isTRUE(all(result == expected))
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
