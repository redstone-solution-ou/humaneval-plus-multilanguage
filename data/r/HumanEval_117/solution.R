#' Select the words with exactly n consonants
#'
#' Given a string `s` and a natural number `n`, returns all the words of `s`
#' that contain exactly `n` consonants, in the order in which they appear in
#' `s`. If the string `s` is empty, the result is an empty character vector.
#'
#' Note: you may assume that the input string contains only letters and spaces.
#'
#' @param s A single string.
#' @param n A natural number, the number of consonants to look for.
#' @return A character vector of the selected words, `character(0)` if there
#'   are none.
#' @examples
#' select_words("Mary had a little lamb", 4)  # "little"
#' select_words("Mary had a little lamb", 3)  # c("Mary", "lamb")
#' select_words("simple white space", 2)      # character(0)
#' select_words("Hello world", 4)             # "world"
#' select_words("Uncle sam", 3)               # "Uncle"
select_words <- function(s, n) {
  words <- strsplit(s, "[[:space:]]+")[[1]]
  words <- words[nzchar(words)]
  consonants <- nchar(gsub("[aeiouAEIOU]", "", words))
  words[consonants == n]
}
