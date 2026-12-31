#' Count the occurrences of a substring
#'
#' Find how many times a given substring can be found in the original string.
#' Overlapping occurrences are counted.
#'
#' @param string A character string to search in.
#' @param substring A character string to search for.
#' @return An integer, the number of (possibly overlapping) occurrences of
#'   `substring` in `string`.
#' @examples
#' how_many_times("", "a")       # 0
#' how_many_times("aaa", "a")    # 3
#' how_many_times("aaaa", "aa")  # 3
how_many_times <- function(string, substring) {
  n <- nchar(string)
  m <- nchar(substring)
  if (m > n) {
    return(0L)
  }
  starts <- seq_len(n - m + 1L)
  pieces <- base::substring(string, starts, starts + m - 1L)
  sum(pieces == substring)
}
