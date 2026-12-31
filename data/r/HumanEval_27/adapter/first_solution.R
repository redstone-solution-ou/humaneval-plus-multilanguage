# Uppercase mappings that toupper() does not do. In each item, the first
# character is the lowercase one, and the rest is its uppercase form.
.special_upper <- c(
  "\u00dfSS", "\u0149\u02bcN", "\u01f0J\u030c",
  "\u0390\u0399\u0308\u0301", "\u03b0\u03a5\u0308\u0301",
  "\u0587\u0535\u0552",
  "\u1e96H\u0331", "\u1e97T\u0308", "\u1e98W\u030a", "\u1e99Y\u030a",
  "\u1e9aA\u02be",
  "\ufb00FF", "\ufb01FI", "\ufb02FL", "\ufb03FFI", "\ufb04FFL",
  "\ufb05ST", "\ufb06ST",
  "\ufb13\u0544\u0546", "\ufb14\u0544\u0535", "\ufb15\u0544\u053b",
  "\ufb16\u054e\u0546", "\ufb17\u0544\u053d",
  "\u1f50\u03a5\u0313", "\u1f52\u03a5\u0313\u0300",
  "\u1f54\u03a5\u0313\u0301", "\u1f56\u03a5\u0313\u0342",
  "\u1fb6\u0391\u0342", "\u1fc6\u0397\u0342",
  "\u1fd2\u0399\u0308\u0300", "\u1fd3\u0399\u0308\u0301",
  "\u1fd6\u0399\u0342", "\u1fd7\u0399\u0308\u0342",
  "\u1fe2\u03a5\u0308\u0300", "\u1fe3\u03a5\u0308\u0301",
  "\u1fe4\u03a1\u0313", "\u1fe6\u03a5\u0342", "\u1fe7\u03a5\u0308\u0342",
  "\u1ff6\u03a9\u0342",
  "\u1fb2\u1fba\u0399", "\u1fb3\u0391\u0399", "\u1fb4\u0386\u0399",
  "\u1fb7\u0391\u0342\u0399",
  "\u1fc2\u1fca\u0399", "\u1fc3\u0397\u0399", "\u1fc4\u0389\u0399",
  "\u1fc7\u0397\u0342\u0399",
  "\u1ff2\u1ffa\u0399", "\u1ff3\u03a9\u0399", "\u1ff4\u038f\u0399",
  "\u1ff7\u03a9\u0342\u0399",
  # Greek vowels with an iota subscript
  vapply(0:7, function(i) intToUtf8(c(0x1f80 + i, 0x1f08 + i, 0x399)), ""),
  vapply(0:7, function(i) intToUtf8(c(0x1f90 + i, 0x1f28 + i, 0x399)), ""),
  vapply(0:7, function(i) intToUtf8(c(0x1fa0 + i, 0x1f68 + i, 0x399)), ""),
  # Georgian letters
  vapply(c(0x10d0:0x10fa, 0x10fd:0x10ff),
         function(code) intToUtf8(c(code, code + 0xbc0)), "")
)

# Titlecase characters: neither uppercase nor lowercase.
.titlecase <- intToUtf8(
  c(0x1c5, 0x1c8, 0x1cb, 0x1f2, 0x1f88:0x1f8f, 0x1f98:0x1f9f,
    0x1fa8:0x1faf, 0x1fbc, 0x1fcc, 0x1ffc),
  multiple = TRUE
)

# TRUE if the capital sigma at position i is at the end of a word.
.is_final_sigma <- function(chars, i) {
  ignorable <- paste0("[\\p{Mn}\\p{Me}\\p{Cf}\\p{Lm}\\p{Sk}'.:",
                      "\u00b7\u2018\u2019\u2024\u2027]*")
  before <- paste(chars[seq_len(i - 1)], collapse = "")
  after <- paste(chars[-seq_len(i)], collapse = "")
  grepl(paste0("\\p{L&}", ignorable, "$"), before, perl = TRUE) &&
    !grepl(paste0("^", ignorable, "\\p{L&}"), after, perl = TRUE)
}

#' Flip the case of a string
#'
#' For a given string, flip lowercase characters to uppercase and uppercase
#' characters to lowercase. All the other characters stay the same.
#'
#' The string is UTF-8 text that may hold non-ASCII characters. A character is
#' a Unicode code point, not a byte or a UTF-16 unit. The full Unicode case
#' mappings apply, so the result can be longer than the input: for example, the
#' uppercase of "\u00df" (sharp s) is "SS". Titlecase characters, such as
#' "\u01c5", stay the same. A capital sigma "\u03a3" at the end of a word
#' becomes the final sigma "\u03c2", and "\u03c3" elsewhere.
#'
#' @param string A character string (a character vector of length 1).
#' @return A character string: `string` with the case of its letters flipped.
#'
#' @examples
#' flip_case("Hello")
#' # [1] "hELLO"
flip_case <- function(string) {
  chars <- strsplit(string, "")[[1]]
  lower <- tolower(chars)
  flipped <- ifelse(lower != chars, lower, toupper(chars))

  special <- match(chars, substr(.special_upper, 1, 1))
  found <- !is.na(special)
  flipped[found] <- substring(.special_upper[special[found]], 2)

  title <- chars %in% .titlecase
  flipped[title] <- chars[title]

  flipped[chars == "\u0130"] <- "i\u0307"
  for (i in which(chars == "\u03a3")) {
    flipped[i] <- if (.is_final_sigma(chars, i)) "\u03c2" else "\u03c3"
  }

  paste(flipped, collapse = "")
}
