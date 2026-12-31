show_value <- function(value) {
  paste(deparse(value, control = c("keepNA", "digits17")), collapse = " ")
}

check <- function(c, x, y, expected) {
  result <- add(x, y)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
