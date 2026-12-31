show_value <- function(value) {
  paste(deparse(value), collapse = " ")
}

check <- function(c, x, y, z, expected) {
  result <- any_int(x, y, z)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
