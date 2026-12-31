#' Count uppercase vowels at even indices
#'
#' Given a string `s`, count the uppercase vowels (A, E, I, O, U) that are at
#' even indices. Indices are counted from 0, so the even indices are those of
#' the 1st, 3rd, 5th, ... characters of the string.
#'
#' @param s A single character string.
#' @return A single integer, the number of uppercase vowels at even indices.
#'
#' @examples
#' count_upper("aBCdEf")  # returns 1
#' count_upper("abcdefg") # returns 0
#' count_upper("dBBE")    # returns 0
count_upper <- function(s) {
  chars <- strsplit(s, "")[[1]]
  # A 0-based even index is an odd position in R.
  at_even_index <- seq_along(chars) %% 2 == 1
  sum(at_even_index & chars %in% c("A", "E", "I", "O", "U"))
}
