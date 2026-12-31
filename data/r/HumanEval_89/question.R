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
  stop("not implemented")
}
