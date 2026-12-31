#' Most frequent letters of a string
#'
#' Given a string of lowercase letters separated by spaces, find the letter
#' that is repeated the most and return it with its count. If several letters
#' have the same highest count, return all of them.
#'
#' The string is UTF-8 and may hold non-ASCII letters. A character is a Unicode
#' code point, not a byte or a UTF-16 unit.
#'
#' @param test A single character string of space separated letters.
#' @return A named integer vector: the names are the letters and the values are
#'   their counts. The order of the elements does not matter. If the string has
#'   no letters, the result is an empty integer vector.
#'
#' @examples
#' histogram("a b c")      # c(a = 1L, b = 1L, c = 1L)
#' histogram("a b b a")    # c(a = 2L, b = 2L)
#' histogram("a b c a b")  # c(a = 2L, b = 2L)
#' histogram("b b b b a")  # c(b = 4L)
#' histogram("")           # integer(0)
histogram <- function(test) {
  tokens <- strsplit(test, " ", fixed = TRUE)[[1]]
  tokens <- tokens[nzchar(tokens)]
  if (length(tokens) == 0L) {
    return(integer(0))
  }
  keys <- unique(tokens)
  counts <- tabulate(match(tokens, keys), nbins = length(keys))
  names(counts) <- keys
  counts[counts == max(counts)]
}
