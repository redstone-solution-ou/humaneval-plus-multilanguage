#' Sum of the codes of the uppercase characters
#'
#' Takes a string and returns the sum of the ASCII codes of its uppercase
#' characters only. All other characters are ignored.
#'
#' @param s A character string (a character vector of length 1), possibly empty.
#' @return An integer: the sum of the ASCII codes of the uppercase characters
#'   of `s`, or 0 if there are none.
#'
#' @examples
#' digit_sum("")        # 0
#' digit_sum("abAB")    # 131
#' digit_sum("abcCd")   # 67
#' digit_sum("helloE")  # 69
#' digit_sum("woArBld") # 131
#' digit_sum("aAaaaXa") # 153
digit_sum <- function(s) {
  codes <- utf8ToInt(s)
  sum(codes[codes >= 65L & codes <= 90L])
}
