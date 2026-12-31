#' Validate a date string
#'
#' Checks whether a given date string is valid.
#'
#' The date is valid if all of the following rules are satisfied:
#' 1. The date string is not empty.
#' 2. The number of days is not less than 1 or higher than 31 for months
#'    1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
#'    than 30 for months 4, 6, 9, 11. The number of days is not less than 1 or
#'    higher than 29 for month 2.
#' 3. The month is not less than 1 or higher than 12.
#' 4. The date is in the format mm-dd-yyyy.
#'
#' @param date A character string, the date to validate.
#' @return `TRUE` if the date is valid, `FALSE` otherwise.
#'
#' @examples
#' valid_date("03-11-2000")  # TRUE
#' valid_date("15-01-2012")  # FALSE
#' valid_date("04-0-2040")   # FALSE
#' valid_date("06-04-2020")  # TRUE
#' valid_date("06/04/2020")  # FALSE
valid_date <- function(date) {
  if (!grepl("^[0-9]{2}-[0-9]{2}-[0-9]{4}$", date)) {
    return(FALSE)
  }
  month <- as.integer(substr(date, 1, 2))
  day <- as.integer(substr(date, 4, 5))
  if (month < 1L || month > 12L) {
    return(FALSE)
  }
  max_days <- c(31L, 29L, 31L, 30L, 31L, 30L, 31L, 31L, 30L, 31L, 30L, 31L)
  day >= 1L && day <= max_days[month]
}
