object Solution {

  private def strength(extension: String): Int =
    extension.count(_.isUpper) - extension.count(_.isLower)

  /** Finds the strongest extension of a class.
    *
    * You are given the name of a class and a non-empty list of extensions. The
    * extensions are to be used to load additional classes to the class. The
    * strength of an extension is defined as follows: let CAP be the number of
    * uppercase letters in the extension's name, and let SM be the number of
    * lowercase letters in the extension's name; the strength is the difference
    * CAP - SM.
    *
    * Find the strongest extension and return a string in this format:
    * `ClassName.StrongestExtensionName`. If two or more extensions have the same
    * strength, choose the one that comes first in the list.
    *
    * For example, given the class `"Slices"` and the extensions
    * `List("SErviNGSliCes", "Cheese", "StuFfed")`, the result is
    * `"Slices.SErviNGSliCes"`, since `"SErviNGSliCes"` is the strongest extension
    * (its strength is -1).
    *
    * Example:
    * {{{
    * strongestExtension("my_class", List("AA", "Be", "CC")) == "my_class.AA"
    * }}}
    *
    * @param className the name of the class
    * @param extensions the names of the extensions
    * @return the class name and the strongest extension's name, joined by a dot
    */
  def strongestExtension(className: String, extensions: List[String]): String =
    // maxBy returns the first element with the largest value.
    s"$className.${extensions.maxBy(strength)}"
}
