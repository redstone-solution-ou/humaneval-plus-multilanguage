#' Count the boredoms in a string
#'
#' You'll be given a string of words, and your task is to count the number
#' of boredoms. A boredom is a sentence that starts with the word "I".
#' Sentences are delimited by ".", "?" or "!".
#'
#' @param s A character string of words.
#' @return The number of boredoms, as an integer.
#'
#' @examples
#' is_bored("Hello world")
#' # [1] 0
#' is_bored("The sky is blue. The sun is shining. I love this weather")
#' # [1] 1
is_bored <- function(s) {
  # Split at each delimiter and drop the whitespace that leads each sentence.
  sentences <- strsplit(s, "[.?!]", perl = TRUE)[[1]]
  sentences <- sub("(*UCP)^[\\s\\x1c-\\x1f]+", "", sentences, perl = TRUE)
  sum(startsWith(sentences, "I "))
}
