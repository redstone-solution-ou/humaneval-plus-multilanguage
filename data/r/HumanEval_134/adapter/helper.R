show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, txt, expected) {
  result <- check_if_last_char_is_a_letter(txt)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
