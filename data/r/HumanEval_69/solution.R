#' Greatest integer whose frequency is at least its own value
#'
#' You are given a non-empty numeric vector of positive integers. Return the
#' greatest integer that is greater than zero and has a frequency greater than
#' or equal to the value of the integer itself. The frequency of an integer is
#' the number of times it appears in the vector.
#' If no such value exists, return -1.
#'
#' @param lst A non-empty numeric vector of positive whole numbers.
#' @return A single number: the greatest such integer, or -1 if there is none.
#'
#' @examples
#' search(c(4, 1, 2, 2, 3, 1))           # 2
#' search(c(1, 2, 2, 3, 3, 3, 4, 4, 4))  # 3
#' search(c(5, 5, 4, 4, 4))              # -1
search <- function(lst) {
  values <- unique(lst)
  freq <- tabulate(match(lst, values), nbins = length(values))
  matches <- values[values > 0 & freq >= values]
  if (length(matches) == 0) {
    return(-1)
  }
  max(matches)
}
