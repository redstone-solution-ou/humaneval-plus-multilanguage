#' Find the strongest extension of a class
#'
#' You are given the name of a class (a string) and a character vector of
#' extensions. The extensions are to be used to load additional classes to the
#' class. The strength of an extension is defined as follows: let CAP be the
#' number of uppercase letters in the extension's name, and let SM be the
#' number of lowercase letters in the extension's name; the strength is given
#' by the difference CAP - SM.
#'
#' Find the strongest extension and return a string in this format:
#' ClassName.StrongestExtensionName.
#'
#' If two or more extensions have the same strength, choose the one that comes
#' first in the vector.
#'
#' For example, if you are given "Slices" as the class and the extensions
#' c("SErviNGSliCes", "Cheese", "StuFfed"), then you should return
#' "Slices.SErviNGSliCes", since "SErviNGSliCes" is the strongest extension
#' (its strength is -1).
#'
#' @param class_name A single string, the name of the class.
#' @param extensions A character vector of extension names.
#' @return A single string, the class name and the strongest extension joined
#'   by a dot.
#' @examples
#' strongest_extension("my_class", c("AA", "Be", "CC"))  # "my_class.AA"
strongest_extension <- function(class_name, extensions) {
  upper <- nchar(gsub("\\P{Lu}", "", extensions, perl = TRUE))
  lower <- nchar(gsub("\\P{Ll}", "", extensions, perl = TRUE))
  # which.max() returns the first maximum, which settles ties.
  paste0(class_name, ".", extensions[which.max(upper - lower)])
}
