# Case mappings that give several characters: letter, then its swapped form.
multi_char_swaps <- matrix(c(
  "\u00df", "SS",
  "\u0130", "i\u0307",
  "\u0149", "\u02bcN",
  "\u01f0", "J\u030c",
  "\u0390", "\u0399\u0308\u0301",
  "\u03b0", "\u03a5\u0308\u0301",
  "\u0587", "\u0535\u0552",
  "\u1e96", "H\u0331",
  "\u1e97", "T\u0308",
  "\u1e98", "W\u030a",
  "\u1e99", "Y\u030a",
  "\u1e9a", "A\u02be",
  "\u1f50", "\u03a5\u0313",
  "\u1f52", "\u03a5\u0313\u0300",
  "\u1f54", "\u03a5\u0313\u0301",
  "\u1f56", "\u03a5\u0313\u0342",
  "\u1fb2", "\u1fba\u0399",
  "\u1fb3", "\u0391\u0399",
  "\u1fb4", "\u0386\u0399",
  "\u1fb6", "\u0391\u0342",
  "\u1fb7", "\u0391\u0342\u0399",
  "\u1fc2", "\u1fca\u0399",
  "\u1fc3", "\u0397\u0399",
  "\u1fc4", "\u0389\u0399",
  "\u1fc6", "\u0397\u0342",
  "\u1fc7", "\u0397\u0342\u0399",
  "\u1fd2", "\u0399\u0308\u0300",
  "\u1fd3", "\u0399\u0308\u0301",
  "\u1fd6", "\u0399\u0342",
  "\u1fd7", "\u0399\u0308\u0342",
  "\u1fe2", "\u03a5\u0308\u0300",
  "\u1fe3", "\u03a5\u0308\u0301",
  "\u1fe4", "\u03a1\u0313",
  "\u1fe6", "\u03a5\u0342",
  "\u1fe7", "\u03a5\u0308\u0342",
  "\u1ff2", "\u1ffa\u0399",
  "\u1ff3", "\u03a9\u0399",
  "\u1ff4", "\u038f\u0399",
  "\u1ff6", "\u03a9\u0342",
  "\u1ff7", "\u03a9\u0342\u0399",
  "\ufb00", "FF",
  "\ufb01", "FI",
  "\ufb02", "FL",
  "\ufb03", "FFI",
  "\ufb04", "FFL",
  "\ufb05", "ST",
  "\ufb06", "ST",
  "\ufb13", "\u0544\u0546",
  "\ufb14", "\u0544\u0535",
  "\ufb15", "\u0544\u053b",
  "\ufb16", "\u054e\u0546",
  "\ufb17", "\u0544\u053d"
), ncol = 2, byrow = TRUE)

# Greek small letters with iota subscript: U+1F80..87, U+1F90..97, U+1FA0..A7.
multi_char_swaps <- rbind(
  multi_char_swaps,
  cbind(
    intToUtf8(c(0x1F80 + 0:7, 0x1F90 + 0:7, 0x1FA0 + 0:7), multiple = TRUE),
    paste0(
      intToUtf8(c(0x1F08 + 0:7, 0x1F28 + 0:7, 0x1F68 + 0:7), multiple = TRUE),
      "\u0399"
    )
  )
)

# Swap the case of each element of a vector of single characters.
swap_case <- function(chars) {
  upper <- grepl("\\p{Lu}", chars, perl = TRUE)
  lower <- grepl("\\p{Ll}", chars, perl = TRUE)
  result <- chars
  result[upper] <- tolower(chars[upper])
  result[lower] <- toupper(chars[lower])
  idx <- match(chars, multi_char_swaps[, 1])
  special <- !is.na(idx)
  result[special] <- multi_char_swaps[idx[special], 2]
  result
}

#' Swap the case of the letters of a string, or reverse the string
#'
#' Every character of `s` that is a letter has its case reversed, from lower
#' to upper or vice versa; every other character is kept as it is.
#' If the string contains no letters, the whole string is reversed instead.
#'
#' The string is UTF-8 and may hold non-ASCII text. A character is a Unicode
#' code point, not a byte or a UTF-16 unit. A letter is any character of the
#' Unicode general category L, so a letter without case (for example a CJK
#' ideograph) counts as a letter and is kept as it is. Each letter is converted
#' on its own, with the full Unicode case mapping, which may give several
#' characters: for example, "\u00df" (sharp s) becomes "SS".
#'
#' @param s A single character string, possibly empty.
#' @return A single character string.
#'
#' @examples
#' solve("1234")  # "4321"
#' solve("ab")    # "AB"
#' solve("#a@C")  # "#A@c"
solve <- function(s) {
  chars <- intToUtf8(utf8ToInt(enc2utf8(s)), multiple = TRUE)
  if (any(grepl("\\p{L}", chars, perl = TRUE))) {
    paste(swap_case(chars), collapse = "")
  } else {
    paste(rev(chars), collapse = "")
  }
}
