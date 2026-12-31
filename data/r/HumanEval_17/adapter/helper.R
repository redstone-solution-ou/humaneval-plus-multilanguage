check <- function(c, music_string, expected) {
  result <- parse_music(music_string)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    isTRUE(all(result == expected))
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ), call. = FALSE)
  }
  invisible(NULL)
}
