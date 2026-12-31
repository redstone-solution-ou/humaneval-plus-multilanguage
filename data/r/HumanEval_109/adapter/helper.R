check <- function(c, arr, expected) {
  result <- move_one_ball(arr)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c),
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
