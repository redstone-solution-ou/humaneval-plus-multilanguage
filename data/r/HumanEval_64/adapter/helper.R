check <- function(c, s, expected) {
  result <- vowels_count(s)
  ok <- is.numeric(result) && length(result) == 1L &&
    !is.na(result) && result == expected
  if (!ok) {
    shown <- paste(deparse(result), collapse = " ")
    stop(sprintf("case %d: got %s, expected %d", c, shown, expected))
  }
  invisible(NULL)
}
