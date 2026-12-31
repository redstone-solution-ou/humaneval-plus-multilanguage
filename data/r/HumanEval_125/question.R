#' Split a string into words, or count its odd-order lower-case letters
#'
#' Given a string of words, return the words split on whitespace. If the text
#' contains no whitespace, split on commas `,` instead. If the text contains
#' no comma either, return the number of lower-case letters with odd order in
#' the alphabet, where "a" has order 0, "b" has order 1, ..., "z" has order 25.
#'
#' @param txt A single character string.
#' @return A character vector of words, or a single integer: the number of
#'   lower-case letters with odd order.
#'
#' @examples
#' split_words("Hello world!")  # c("Hello", "world!")
#' split_words("Hello,world!")  # c("Hello", "world!")
#' split_words("abcdef")        # 3L
split_words <- function(txt) {
  stop("not implemented")
}
