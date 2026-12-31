#' Split a string into words
#'
#' You will be given a string of words separated by commas or spaces. Your task
#' is to split the string into words and return a character vector of the words.
#'
#' Any run of commas and whitespace characters counts as a single separator, so
#' the result never contains empty strings.
#'
#' @param s A single string.
#' @return An unnamed character vector of the words, in order;
#'   `character(0)` if there are no words.
#'
#' @examples
#' words_string("Hi, my name is John")
#' # c("Hi", "my", "name", "is", "John")
#' words_string("One, two, three, four, five, six")
#' # c("One", "two", "three", "four", "five", "six")
words_string <- function(s) {
  # Code points of the comma and of the ASCII and Unicode whitespace characters.
  separators <- c(
    utf8ToInt(","), 0x09:0x0D, 0x1C:0x20, 0x85, 0xA0, 0x1680,
    0x2000:0x200A, 0x2028, 0x2029, 0x202F, 0x205F, 0x3000
  )
  codes <- utf8ToInt(enc2utf8(s))
  is_sep <- codes %in% separators
  # Characters of the same word have the same number of separators before them.
  word_id <- cumsum(is_sep)[!is_sep]
  words <- split(codes[!is_sep], word_id)
  vapply(words, intToUtf8, character(1), USE.NAMES = FALSE)
}
