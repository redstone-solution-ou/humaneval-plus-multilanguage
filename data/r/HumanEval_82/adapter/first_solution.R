#' Check whether the length of a string is a prime number
#'
#' @param string A single character string (UTF-8). Its length is its number
#'   of characters, not of bytes.
#' @return `TRUE` if the number of characters of `string` is a prime number,
#'   `FALSE` otherwise.
#' @examples
#' prime_length("Hello")   # TRUE
#' prime_length("abcdcba") # TRUE
#' prime_length("kittens") # TRUE
#' prime_length("orange")  # FALSE
prime_length <- function(string) {
  n <- nchar(string, type = "chars")
  if (n < 2) {
    return(FALSE)
  }
  d <- 2
  while (d * d <= n) {
    if (n %% d == 0) {
      return(FALSE)
    }
    d <- d + 1
  }
  TRUE
}
