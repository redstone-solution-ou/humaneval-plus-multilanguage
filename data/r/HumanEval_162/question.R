#' MD5 hash of a string
#'
#' Given a string `text`, return its MD5 hash as a string of 32 lowercase
#' hexadecimal digits. The hash is computed on the UTF-8 bytes of `text`.
#' If `text` is an empty string, return `NULL`.
#'
#' Use only the base, stats, utils and methods packages.
#'
#' @param text A single character string.
#' @return A single character string, or `NULL` if `text` is empty.
#'
#' @examples
#' string_to_md5("Hello world")  # "3e25960a79dbc69b674cd4ec67a72c62"
string_to_md5 <- function(text) {
  stop("not implemented")
}
