show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "digits17")), collapse = " ")
}

check <- function(c, arr, expected) {
  result <- sort_array(arr)
  if (!is.numeric(result) ||
      !identical(as.double(result), as.double(expected))) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
