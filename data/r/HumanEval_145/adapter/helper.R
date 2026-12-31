show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, nums, expected) {
  result <- order_by_points(nums)
  if (!is.numeric(result) || !identical(as.double(result), as.double(expected))) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
