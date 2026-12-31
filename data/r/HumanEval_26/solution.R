#' Remove every element that occurs more than once
#'
#' From a vector of whole numbers, remove all elements that occur more than
#' once. The order of the elements left is the same as in the input.
#'
#' @param numbers A numeric vector of whole numbers, possibly empty.
#' @return A numeric vector of the elements that occur exactly once in
#'   `numbers`, in their original order (`numeric(0)` if there are none).
#'
#' @examples
#' remove_duplicates(c(1, 2, 3, 2, 4))
#' # [1] 1 3 4
remove_duplicates <- function(numbers) {
  repeated <- duplicated(numbers) | duplicated(numbers, fromLast = TRUE)
  numbers[!repeated]
}
