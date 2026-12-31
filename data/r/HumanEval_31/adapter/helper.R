check <- function(c, n, expected) {
  result <- is_prime(n)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: is_prime(%s) returned %s, expected %s",
      c,
      format(n, digits = 17, scientific = FALSE),
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
