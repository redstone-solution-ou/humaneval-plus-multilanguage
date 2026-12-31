#' Check whether a file name is valid
#'
#' Takes a string representing a file's name, and returns "Yes" if the file's
#' name is valid, and "No" otherwise.
#'
#' A file's name is considered to be valid if and only if all the following
#' conditions are met:
#' - There are no more than three digits ("0"-"9") in the file's name.
#' - The file's name contains exactly one dot ".".
#' - The substring before the dot is not empty, and it starts with a letter
#'   from the Latin alphabet ("a"-"z" and "A"-"Z").
#' - The substring after the dot is one of "txt", "exe" and "dll".
#'
#' The file name is a UTF-8 string that may hold non-ASCII text. A character
#' is a Unicode code point, not a byte. Only the ASCII digits and the ASCII
#' letters listed above count as digits and letters.
#'
#' @param file_name A single character string, the file's name.
#' @return A single character string, "Yes" or "No".
#'
#' @examples
#' file_name_check("example.txt")   # "Yes"
#' file_name_check("1example.dll")  # "No" (the name should start with a Latin letter)
file_name_check <- function(file_name) {
  # Work on code points, so that the result does not depend on the locale.
  codes <- utf8ToInt(file_name)

  digits <- utf8ToInt("0"):utf8ToInt("9")
  if (sum(codes %in% digits) > 3) {
    return("No")
  }

  dot <- which(codes == utf8ToInt("."))
  if (length(dot) != 1 || dot == 1) {
    return("No")
  }

  latin_letters <- utf8ToInt(paste(c(letters, LETTERS), collapse = ""))
  if (!(codes[1] %in% latin_letters)) {
    return("No")
  }

  extension <- intToUtf8(codes[-seq_len(dot)])
  if (extension %in% c("txt", "exe", "dll")) "Yes" else "No"
}
