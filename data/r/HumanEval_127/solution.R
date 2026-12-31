is_prime <- function(n) {
  if (n < 2) {
    return(FALSE)
  }
  if (n < 4) {
    return(TRUE)
  }
  if (n %% 2 == 0) {
    return(FALSE)
  }
  d <- 3
  while (d * d <= n) {
    if (n %% d == 0) {
      return(FALSE)
    }
    d <- d + 2
  }
  TRUE
}

#' Is the length of the intersection of two intervals prime?
#'
#' You are given two intervals, where each interval is a numeric vector of two
#' whole numbers. For example, interval = c(start, end) = c(1, 2).
#' The given intervals are closed, which means that the interval c(start, end)
#' includes both start and end.
#' For each given interval, it is assumed that its start is less than or equal
#' to its end.
#'
#' Your task is to determine whether the length of the intersection of these
#' two intervals is a prime number.
#' For example, the intersection of the intervals c(1, 3) and c(2, 4) is
#' c(2, 3), whose length is 1, which is not a prime number.
#'
#' If the length of the intersection is a prime number, return "YES",
#' otherwise, return "NO".
#' If the two intervals don't intersect, return "NO".
#'
#' @param interval1 A numeric vector c(start, end) of whole numbers.
#' @param interval2 A numeric vector c(start, end) of whole numbers.
#' @return A string, either "YES" or "NO".
#'
#' @examples
#' intersection(c(1, 2), c(2, 3))    # "NO"
#' intersection(c(-1, 1), c(0, 4))   # "NO"
#' intersection(c(-3, -1), c(-5, 5)) # "YES"
intersection <- function(interval1, interval2) {
  start <- max(interval1[1], interval2[1])
  end <- min(interval1[2], interval2[2])
  if (is_prime(end - start)) "YES" else "NO"
}
