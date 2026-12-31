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

# Split a string on commas, without empty words.
split_commas <- function(text) {
  codes <- utf8ToInt(text)
  is_comma <- codes == utf8ToInt(",")
  group <- factor(cumsum(is_comma)[!is_comma], levels = 0:sum(is_comma))
  pieces <- split(codes[!is_comma], group)
  words <- unname(vapply(pieces, function(piece) {
    if (length(piece) == 0L) "" else intToUtf8(piece)
  }, character(1)))
  words[nzchar(words)]
}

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
  codes <- utf8ToInt(txt)
  if (any(codes %in% utf8ToInt(" \n\r\t"))) {
    split_whitespace(txt)
  } else if (grepl(",", txt, fixed = TRUE)) {
    split_commas(txt)
  } else {
    chars <- vapply(codes, intToUtf8, character(1))
    is_lower <- grepl("^\\p{Ll}$", chars, perl = TRUE)
    sum(is_lower & (codes - utf8ToInt("a")) %% 2L == 1L)
  }
}
