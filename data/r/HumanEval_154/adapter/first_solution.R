#' Check for a rotation of a word inside another word
#'
#' You are given two words. Return `TRUE` if the second word or any of its
#' rotations is a substring of the first word, and `FALSE` otherwise.
#' The empty word is a substring of every word.
#'
#' @param a A character string, the word to search in.
#' @param b A character string, the word whose rotations are searched for.
#' @return A single logical value, `TRUE` or `FALSE`.
#'
#' @examples
#' cycpattern_check("abcd", "abd")      # FALSE
#' cycpattern_check("hello", "ell")     # TRUE
#' cycpattern_check("whassup", "psus")  # FALSE
#' cycpattern_check("abab", "baa")      # TRUE
#' cycpattern_check("efef", "eeff")     # FALSE
#' cycpattern_check("himenss", "simen") # TRUE
cycpattern_check <- function(a, b) {
  len_a <- nchar(a)
  len_b <- nchar(b)
  if (len_b == 0L) {
    return(TRUE)
  }
  if (len_b > len_a) {
    return(FALSE)
  }
  rotation_starts <- seq_len(len_b)
  rotations <- substring(
    paste0(b, b), rotation_starts, rotation_starts + len_b - 1L
  )
  window_starts <- seq_len(len_a - len_b + 1L)
  windows <- substring(a, window_starts, window_starts + len_b - 1L)
  any(rotations %in% windows)
}
