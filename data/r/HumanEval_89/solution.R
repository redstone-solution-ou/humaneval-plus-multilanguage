#' Encrypt a string with a rotated alphabet
#'
#' Encrypts a string by rotating the alphabet so that each lowercase letter
#' shifts down by two multiplied by two places, wrapping around from "z" to
#' "a". All other characters are left unchanged.
#'
#' @param s A character string.
#' @return The encrypted character string.
#'
#' @examples
#' encrypt("hi")         # "lm"
#' encrypt("asdfghjkl")  # "ewhjklnop"
#' encrypt("gf")         # "kj"
#' encrypt("et")         # "ix"
encrypt <- function(s) {
  codes <- utf8ToInt(s)
  a <- utf8ToInt("a")
  z <- utf8ToInt("z")
  is_lower <- codes >= a & codes <= z
  codes[is_lower] <- (codes[is_lower] - a + 4L) %% 26L + a
  intToUtf8(codes)
}
