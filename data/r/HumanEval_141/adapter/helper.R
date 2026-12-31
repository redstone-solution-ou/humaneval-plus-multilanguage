check <- function(c, file_name, expected) {
  result <- file_name_check(file_name)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
