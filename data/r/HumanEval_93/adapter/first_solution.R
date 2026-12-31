#' Encode a message
#'
#' Encodes a message in such a way that it swaps the case of all letters and
#' replaces all vowels in the message with the letter that appears 2 places
#' ahead of that vowel in the English alphabet.
#' Assume only letters.
#'
#' @param message A character string, the message to encode.
#' @return A character string, the encoded message.
#'
#' @examples
#' encode("test")
#' # [1] "TGST"
#' encode("This is a message")
#' # [1] "tHKS KS C MGSSCGG"
encode <- function(message) {
  old <- paste(c(letters, LETTERS), collapse = "")
  new <- paste(c(LETTERS, letters), collapse = "")
  swapped <- chartr(old, new, message)
  chartr("aeiouAEIOU", "cgkqwCGKQW", swapped)
}
