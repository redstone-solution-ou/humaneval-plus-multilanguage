#' Find the two closest elements
#'
#' From a supplied numeric vector (of length at least two), select and return
#' the two numbers that are the closest to each other, in order (smaller
#' number, larger number).
#'
#' @param numbers A numeric vector of length at least two.
#' @return A numeric vector of length two: the smaller number, then the larger
#'   number.
#'
#' @examples
#' find_closest_elements(c(1.0, 2.0, 3.0, 4.0, 5.0, 2.2))
#' # [1] 2.0 2.2
#' find_closest_elements(c(1.0, 2.0, 3.0, 4.0, 5.0, 2.0))
#' # [1] 2 2
find_closest_elements <- function(numbers) {
  n <- length(numbers)
  closest <- numbers[1:2]
  distance <- abs(numbers[1] - numbers[2])
  for (i in seq_len(n - 1)) {
    for (j in (i + 1):n) {
      new_distance <- abs(numbers[i] - numbers[j])
      if (new_distance < distance) {
        distance <- new_distance
        closest <- numbers[c(i, j)]
      }
    }
  }
  sort(closest)
}
