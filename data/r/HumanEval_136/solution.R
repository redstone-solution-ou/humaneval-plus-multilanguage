#' Largest negative and smallest positive integers
#'
#' Create a function that returns a list `list(a, b)`, where `a` is the
#' largest of the negative integers, and `b` is the smallest of the positive
#' integers in a vector.
#' If there are no negative or no positive integers, the corresponding
#' element is `NULL`.
#'
#' @param numbers A numeric vector of whole numbers, possibly empty.
#' @return An unnamed list of length 2; each element is a single number or
#'   `NULL`.
#'
#' @examples
#' largest_smallest_integers(c(2, 4, 1, 3, 5, 7))  # list(NULL, 1)
#' largest_smallest_integers(numeric(0))           # list(NULL, NULL)
#' largest_smallest_integers(c(0))                 # list(NULL, NULL)
largest_smallest_integers <- function(numbers) {
  negatives <- numbers[numbers < 0]
  positives <- numbers[numbers > 0]
  list(
    if (length(negatives) > 0) max(negatives) else NULL,
    if (length(positives) > 0) min(positives) else NULL
  )
}
