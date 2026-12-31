#' Exchange elements to make a vector even
#'
#' Determines whether it is possible to perform an exchange of elements
#' between two numeric vectors to make `lst1` a vector of only even numbers.
#' There is no limit on the number of exchanged elements between `lst1` and
#' `lst2`.
#'
#' @param lst1 A non-empty numeric vector of whole numbers.
#' @param lst2 A non-empty numeric vector of whole numbers.
#' @return The string "YES" if it is possible to exchange elements between
#'   `lst1` and `lst2` so that all the elements of `lst1` are even, and "NO"
#'   otherwise.
#'
#' @examples
#' exchange(c(1, 2, 3, 4), c(1, 2, 3, 4)) # "YES"
#' exchange(c(1, 2, 3, 4), c(1, 5, 3, 4)) # "NO"
exchange <- function(lst1, lst2) {
  odd_count <- sum(lst1 %% 2 != 0)
  even_count <- sum(lst2 %% 2 == 0)
  if (even_count >= odd_count) "YES" else "NO"
}
