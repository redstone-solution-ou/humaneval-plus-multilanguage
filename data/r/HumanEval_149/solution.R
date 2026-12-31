#' Keep the strings of even length, sorted by length
#'
#' Deletes the strings that have an odd number of characters from a character
#' vector, and returns the remaining strings in sorted order.
#'
#' The result is in ascending order of the length of the strings. Strings of
#' the same length are sorted alphabetically, by the code points of their
#' characters (as in the C locale, so "B" comes before "a"). The input may
#' contain duplicates, and they are kept.
#'
#' @param lst A character vector, possibly empty.
#' @return An unnamed character vector with the strings of even length, in
#'   sorted order, or `character(0)` if there are none.
#'
#' @examples
#' sorted_list_sum(c("aa", "a", "aaa"))        # "aa"
#' sorted_list_sum(c("ab", "a", "aaa", "cd"))  # c("ab", "cd")
sorted_list_sum <- function(lst) {
  even <- lst[nchar(lst) %% 2 == 0]
  if (length(even) == 0) {
    return(character(0))
  }
  # The radix method compares strings as in the C locale.
  even[order(nchar(even), even, method = "radix")]
}
