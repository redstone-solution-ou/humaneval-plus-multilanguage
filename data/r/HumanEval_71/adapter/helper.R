check <- function(c, side_a, side_b, side_c, expected) {
  result <- triangle_area(side_a, side_b, side_c)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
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
