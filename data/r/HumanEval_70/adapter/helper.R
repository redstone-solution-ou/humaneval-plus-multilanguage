format_vector <- function(x) {
  if (is.numeric(x)) {
    paste0("c(", paste(format(x, digits = 17, trim = TRUE, scientific = FALSE), collapse = ", "), ")")
  } else {
    paste(deparse(x), collapse = " ")
  }
}

check <- function(c, lst, expected) {
  result <- strange_sort_list(lst)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(result == expected)
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c), format_vector(result), format_vector(expected)
    ))
  }
  invisible(NULL)
}
