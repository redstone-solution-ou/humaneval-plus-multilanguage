show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

same_value <- function(result, expected) {
  if (is.character(expected)) {
    is.character(result) && identical(as.vector(result), expected)
  } else {
    is.numeric(result) && length(result) == 1L && !is.na(result) &&
      as.vector(result) == expected
  }
}

check <- function(c, txt, expected) {
  result <- split_words(txt)
  if (!same_value(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
