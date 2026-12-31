show_value <- function(x) {
  paste(deparse(x, width.cutoff = 500L), collapse = " ")
}

check <- function(c, nums, expected) {
  result <- special_filter(nums)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", as.integer(c),
                 show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
