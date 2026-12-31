#' Encode a string by shifting every character by 5 in the alphabet.
#'
#' A character is a Unicode code point, not a byte. Every code point `x` is
#' mapped to `((x + 5 - utf8ToInt("a")) %% 26) + utf8ToInt("a")`, so the result
#' only holds the letters "a" to "z".
#'
#' @param s A character string (UTF-8).
#' @return The encoded string.
encode_shift <- function(s) {
  a <- utf8ToInt("a")
  intToUtf8((utf8ToInt(enc2utf8(s)) + 5L - a) %% 26L + a)
}

#' Decode a string that was encoded with `encode_shift()`.
#'
#' Takes a string encoded with `encode_shift()` and returns the decoded string,
#' by shifting every character back by 5 in the alphabet "a" to "z", with
#' wrap-around.
#'
#' The string can hold non-ASCII text. A character is a Unicode code point, not
#' a byte or a UTF-16 unit. A character outside "a" to "z" follows the same
#' arithmetic on its code point as in `encode_shift()`, with a shift of -5: each
#' character of the input gives exactly one letter from "a" to "z".
#'
#' @param s A character string (UTF-8), possibly empty.
#' @return The decoded string.
#' @examples
#' decode_shift("fghij")                # "abcde"
#' decode_shift(encode_shift("hello"))  # "hello"
decode_shift <- function(s) {
  a <- utf8ToInt("a")
  intToUtf8((utf8ToInt(enc2utf8(s)) - 5L - a) %% 26L + a)
}
