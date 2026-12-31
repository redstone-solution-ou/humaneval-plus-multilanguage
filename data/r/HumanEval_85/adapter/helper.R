show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, lst, expected) {
  result <- add(lst)
  ok <- is.numeric(result) && length(result) == 1L && isTRUE(as.vector(result == expected))
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
