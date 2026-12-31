show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, strings, expected) {
  result <- concatenate(strings)
  ok <- is.character(result) && length(result) == 1L && !is.na(result) &&
    identical(enc2utf8(as.vector(result)), enc2utf8(expected))
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
