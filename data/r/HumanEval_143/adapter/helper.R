check <- function(c, sentence, expected) {
  result <- words_in_sentence(sentence)
  ok <- is.character(result) && length(result) == 1L && !is.na(result) &&
    as.vector(result) == expected
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result), collapse = " "),
      deparse(expected)
    ))
  }
  invisible(NULL)
}
