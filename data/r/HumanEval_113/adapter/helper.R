show_value <- function(x) {
  paste(deparse(x, width.cutoff = 500L), collapse = " ")
}

check <- function(c, lst, expected) {
  result <- odd_count(lst)
  # Names are ignored: sapply() and vapply() add them to character input.
  if (!identical(unname(result), expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
