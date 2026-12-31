#' Second smallest element of a vector
#'
#' You are given a numeric vector of whole numbers.
#' Write a function next_smallest() that returns the 2nd smallest element of
#' the vector. Equal elements count only once.
#' Return NULL if there is no such element.
#'
#' @param lst A numeric vector of whole numbers, possibly empty.
#' @return The 2nd smallest distinct element as a single number, or NULL if
#'   there is no such element.
#'
#' @examples
#' next_smallest(c(1, 2, 3, 4, 5))  # 2
#' next_smallest(c(5, 1, 4, 3, 2))  # 2
#' next_smallest(numeric(0))        # NULL
#' next_smallest(c(1, 1))           # NULL
next_smallest <- function(lst) {
  distinct <- sort(unique(lst))
  if (length(distinct) < 2) {
    return(NULL)
  }
  distinct[2]
}
