#' Check the case of the names of a list
#'
#' Given a named list, return TRUE if all its names are strings in lower case
#' or all its names are strings in upper case, else return FALSE.
#' The function returns FALSE if the given list is empty.
#'
#' A name is in lower (upper) case if it has at least one letter and all its
#' letters are in lower (upper) case. Other characters, such as digits and
#' underscores, are allowed next to the letters, but a name without any letter
#' is in neither case.
#'
#' @param dict A named list. The values can be of any type.
#' @return A single logical value, TRUE or FALSE.
#'
#' @examples
#' check_dict_case(list(a = "apple", b = "banana"))                    # TRUE
#' check_dict_case(list(a = "apple", A = "banana", B = "banana"))      # FALSE
#' check_dict_case(list(a = "apple", "8" = "banana"))                  # FALSE
#' check_dict_case(list(Name = "John", Age = "36", City = "Houston"))  # FALSE
#' check_dict_case(list(STATE = "NC", ZIP = "12345"))                  # TRUE
check_dict_case <- function(dict) {
  keys <- names(dict)
  if (length(keys) == 0) {
    return(FALSE)
  }
  has_lower <- grepl("\\p{Ll}", keys, perl = TRUE)
  has_upper <- grepl("\\p{Lu}|\\p{Lt}", keys, perl = TRUE)
  all(has_lower & !has_upper) || all(has_upper & !has_lower)
}
