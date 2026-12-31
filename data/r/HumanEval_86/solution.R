#' Order the characters within each word of a string
#'
#' Takes a string and returns an ordered version of it. In the ordered version,
#' every word (words are separated by spaces) is replaced by a new word whose
#' characters are arranged in ascending order of their ASCII value.
#'
#' Note: the order of the words and the blank spaces of the sentence must be
#' kept.
#'
#' @param s A character string (a character vector of length 1).
#' @return A character string: the ordered version of `s`.
#'
#' @examples
#' anti_shuffle("Hi")             # "Hi"
#' anti_shuffle("hello")          # "ehllo"
#' anti_shuffle("Hello World!!!") # "Hello !!!Wdlor"
anti_shuffle <- function(s) {
  codes <- utf8ToInt(s)
  is_space <- codes == 32L
  # Each space starts a new group and stays at the front of its group.
  group <- cumsum(is_space)
  intToUtf8(codes[order(group, !is_space, codes)])
}
