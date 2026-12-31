#' Find the closest vowel between two consonants
#'
#' Finds the vowel closest to the right end of `word` that stands directly
#' between two consonants (case sensitive).
#'
#' Vowels at the beginning and at the end of the word do not count. If no vowel
#' meets the condition above, the result is an empty string.
#'
#' You may assume that `word` contains English letters only.
#'
#' @param word A character string (a character vector of length 1).
#' @return A character string: the vowel found, or `""` if there is none.
#'
#' @examples
#' get_closest_vowel("yogurt")  # "u"
#' get_closest_vowel("FULL")    # "U"
#' get_closest_vowel("quick")   # ""
#' get_closest_vowel("ab")      # ""
get_closest_vowel <- function(word) {
  stop("not implemented")
}
