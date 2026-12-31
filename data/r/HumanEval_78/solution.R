#' Count the prime hexadecimal digits
#'
#' Takes a hexadecimal number as a string and counts the number of its
#' hexadecimal digits that are primes (a prime number, or a prime, is a natural
#' number greater than 1 that is not a product of two smaller natural numbers).
#'
#' Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
#' Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
#' So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
#'
#' Note: you may assume that the input is always a correct hexadecimal number or
#' an empty string, and that the symbols A, B, C, D, E, F are always uppercase.
#'
#' @param num A character string (a character vector of length 1) that holds a
#'   hexadecimal number, or the empty string.
#' @return A single integer: the number of prime digits in `num`.
#'
#' @examples
#' hex_key("AB")                # 1
#' hex_key("1077E")             # 2
#' hex_key("ABED1A33")          # 4
#' hex_key("123456789ABCDEF0")  # 6
#' hex_key("2020")              # 2
hex_key <- function(num) {
  digits <- strsplit(num, "")[[1]]
  sum(digits %in% c("2", "3", "5", "7", "B", "D"))
}
