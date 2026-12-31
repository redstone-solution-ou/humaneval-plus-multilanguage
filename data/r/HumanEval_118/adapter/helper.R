show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, word, expected) {
  result <- get_closest_vowel(word)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)), call. = FALSE)
  }
  invisible(NULL)
}
