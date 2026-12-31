show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, side_a, side_b, side_c, expected) {
  result <- right_angle_triangle(side_a, side_b, side_c)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
