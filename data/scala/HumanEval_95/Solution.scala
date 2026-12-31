object Solution {

  private def isLowerCase(key: String): Boolean =
    key.exists(_.isLower) && !key.exists(c => c.isUpper || c.isTitleCase)

  private def isUpperCase(key: String): Boolean =
    key.exists(_.isUpper) && !key.exists(c => c.isLower || c.isTitleCase)

  /** Checks whether the keys of a map have a consistent case.
    *
    * Returns `true` if all keys are strings in lower case or all keys are
    * strings in upper case, and `false` otherwise. Returns `false` if the given
    * map is empty.
    *
    * A key is in lower case if it contains at least one letter and all its
    * letters are lower case; it is in upper case if it contains at least one
    * letter and all its letters are upper case. Other characters, such as digits
    * and underscores, are ignored. The values of the map do not matter.
    *
    * Examples:
    * {{{
    * checkDictCase(Map("a" -> "apple", "b" -> "banana")) // true
    * checkDictCase(Map("a" -> "apple", "A" -> "banana", "B" -> "banana")) // false
    * checkDictCase(Map("a" -> "apple", "8" -> "banana")) // false
    * checkDictCase(Map("Name" -> "John", "Age" -> "36", "City" -> "Houston")) // false
    * checkDictCase(Map("STATE" -> "NC", "ZIP" -> "12345")) // true
    * }}}
    */
  def checkDictCase(dict: Map[String, Any]): Boolean =
    dict.nonEmpty &&
      (dict.keys.forall(isLowerCase) || dict.keys.forall(isUpperCase))
}
