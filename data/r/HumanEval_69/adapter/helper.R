check <- function(c, lst, expected) {
  result <- search(lst)
  ok <- is.numeric(result) && length(result) == 1 && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
