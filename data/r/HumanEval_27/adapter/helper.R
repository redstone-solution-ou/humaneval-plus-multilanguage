check <- function(c, string, expected) {
  result <- flip_case(string)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c,
                 paste(deparse(result), collapse = " "),
                 paste(deparse(expected), collapse = " ")))
  }
}
