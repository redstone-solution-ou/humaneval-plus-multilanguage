check <- function(c, num, expected) {
  result <- hex_key(num)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", c,
                 paste(deparse(result), collapse = " "),
                 deparse(expected)), call. = FALSE)
  }
  invisible(NULL)
}
