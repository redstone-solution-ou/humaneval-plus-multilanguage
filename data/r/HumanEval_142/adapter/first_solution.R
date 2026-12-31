#' Sum of selectively squared and cubed entries
#'
#' Takes a vector of whole numbers and transforms its entries according to
#' their index, where indexes are counted from 0 (the first entry has index 0,
#' the second entry has index 1, and so on):
#'
#' * an entry whose index is a multiple of 3 is squared;
#' * an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
#' * every other entry is left unchanged.
#'
#' The function then returns the sum of all the resulting entries.
#'
#' @param lst A numeric vector of whole numbers, possibly empty.
#' @return A single number, the sum of the transformed entries (0 for an empty
#'   vector).
#'
#' @examples
#' sum_squares(c(1, 2, 3))            # 6
#' sum_squares(numeric(0))            # 0
#' sum_squares(c(-1, -5, 2, -1, -5))  # -126
sum_squares <- function(lst) {
  x <- as.numeric(lst)
  index <- seq_along(x) - 1
  squared <- index %% 3 == 0
  cubed <- index %% 4 == 0 & !squared
  sum(x[squared] * x[squared]) +
    sum(x[cubed] * x[cubed] * x[cubed]) +
    sum(x[!squared & !cubed])
}
