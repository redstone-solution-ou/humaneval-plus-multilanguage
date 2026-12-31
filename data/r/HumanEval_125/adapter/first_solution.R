# Code points of the Unicode whitespace characters.
whitespace_codes <- c(
  9:13, 28:32, 133L, 160L, 5760L, 8192:8202, 8232L, 8233L, 8239L, 8287L, 12288L
)

# Split a string on runs of whitespace, without empty words.
split_whitespace <- function(text) {
  codes <- utf8ToInt(text)
  is_space <- codes %in% whitespace_codes
  group <- cumsum(is_space)
  words <- split(codes[!is_space], group[!is_space])
  unname(vapply(words, intToUtf8, character(1)))
}

#' Split a string into words, or count its odd-order lower-case letters
#'
#' Given a string of words, return the words split on whitespace. If the text
#' contains no space, split on commas `,` instead (any other whitespace still
#' separates words). Empty words are never part of the result. If the text
#' contains neither a space nor a comma, return the number of lower-case
#' letters with odd order in the alphabet, where "a" has order 0, "b" has
#' order 1, ..., "z" has order 25.
#'
#' @param txt A single character string.
#' @return A character vector of words (`character(0)` if there are none), or
#'   a single integer: the number of lower-case letters with odd order.
#'
#' @examples
#' split_words("Hello world!")  # c("Hello", "world!")
#' split_words("Hello,world!")  # c("Hello", "world!")
#' split_words("abcdef")        # 3L
split_words <- function(txt) {
  if (grepl(" ", txt, fixed = TRUE)) {
    split_whitespace(txt)
  } else if (grepl(",", txt, fixed = TRUE)) {
    split_whitespace(gsub(",", " ", txt, fixed = TRUE))
  } else {
    sum(utf8ToInt(txt) %in% utf8ToInt("bdfhjlnprtvxz"))
  }
}
