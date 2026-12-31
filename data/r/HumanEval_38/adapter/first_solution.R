#' Encode a string by cycling groups of three characters
#'
#' @param s A character string.
#' @return The encoded string.
encode_cyclic <- function(s) {
  # split the string into groups, each of length 3
  starts <- seq(1, max(nchar(s), 1), by = 3)
  groups <- substring(s, starts, starts + 2)
  # cycle the characters in each group, unless the group has fewer than 3
  cycled <- paste0(substring(groups, 2, 3), substring(groups, 1, 1))
  paste(ifelse(nchar(groups) == 3, cycled, groups), collapse = "")
}

#' Decode a string encoded with `encode_cyclic()`
#'
#' @param s A character string encoded with the `encode_cyclic()` function.
#' @return The decoded string.
decode_cyclic <- function(s) {
  starts <- seq(1, max(nchar(s), 1), by = 3)
  groups <- substring(s, starts, starts + 2)
  # move the last character of each full group back to the front
  restored <- paste0(substring(groups, 3, 3), substring(groups, 1, 2))
  paste(ifelse(nchar(groups) == 3, restored, groups), collapse = "")
}
