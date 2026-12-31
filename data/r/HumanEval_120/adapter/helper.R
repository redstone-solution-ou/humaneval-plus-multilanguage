show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, arr, k, expected) {
  result <- maximum(arr, k)
  if (!is.numeric(result) || !identical(as.numeric(result), as.numeric(expected))) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)),
         call. = FALSE)
  }
  invisible(NULL)
}
