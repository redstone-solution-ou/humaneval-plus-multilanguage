#' Remove vowels from a string
#'
#' Returns the string `text` without its vowels (a, e, i, o, u, in lower case
#' or upper case). All the other characters are kept, in the same order.
#'
#' @param text A character string.
#' @return A character string: `text` without the vowels.
#'
#' @examples
#' remove_vowels("")
#' # [1] ""
#' remove_vowels("abcdef\nghijklm")
#' # [1] "bcdf\nghjklm"
#' remove_vowels("abcdef")
#' # [1] "bcdf"
#' remove_vowels("aaaaa")
#' # [1] ""
#' remove_vowels("aaBAA")
#' # [1] "B"
#' remove_vowels("zbcd")
#' # [1] "zbcd"
remove_vowels <- function(text) {
  gsub("[aeiouAEIOU]", "", text)
}
