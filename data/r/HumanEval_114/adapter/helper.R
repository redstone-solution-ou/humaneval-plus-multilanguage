show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "digits17")), collapse = " ")
}

check <- function(c, nums, expected) {
  result <- min_sub_array_sum(nums)
  ok <- is.numeric(result) && length(result) == 1L &&
    !is.na(result) && result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
