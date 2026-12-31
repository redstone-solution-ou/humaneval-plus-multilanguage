is_prime <- function(n) {
  if (n < 2) {
    return(FALSE)
  }
  d <- 2
  while (d * d <= n) {
    if (n %% d == 0) {
      return(FALSE)
    }
    d <- d + 1
  }
  TRUE
}

#' Keep the words of prime length
#'
#' You are given a string representing a sentence. The sentence contains some
#' words separated by a space. Return a string that contains the words from the
#' original sentence whose lengths are prime numbers. The order of the words in
#' the new string is the same as in the original one, and the words are
#' separated by a single space. If no word has a prime length, return "".
#'
#' Constraints:
#'   * 1 <= nchar(sentence) <= 100
#'   * sentence contains only letters (and the spaces between the words)
#'
#' @param sentence A character string (a character vector of length 1).
#' @return A character string with the words of prime length.
#'
#' @examples
#' words_in_sentence("This is a test")
#' # "is"
#'
#' words_in_sentence("lets go for swimming")
#' # "go for"
words_in_sentence <- function(sentence) {
  words <- strsplit(sentence, "[[:space:]]+")[[1]]
  keep <- vapply(nchar(words), is_prime, logical(1))
  paste(words[keep], collapse = " ")
}
