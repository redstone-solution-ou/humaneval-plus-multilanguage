show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, a, expected) {
  result <- is_cube(a)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
