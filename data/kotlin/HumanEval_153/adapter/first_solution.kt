/**
 * Returns the strongest extension of a class, in the format `ClassName.StrongestExtensionName`.
 *
 * You are given the name of a class and a list of extensions. The extensions are to be used to
 * load additional classes to the class. The strength of an extension is defined as follows: let
 * CAP be the number of uppercase letters in the extension's name, and let SM be the number of
 * lowercase letters in the extension's name; the strength is the difference CAP - SM.
 *
 * If two or more extensions have the same strength, choose the one that comes first in the list.
 *
 * For example, given the class `"Slices"` and the extensions
 * `listOf("SErviNGSliCes", "Cheese", "StuFfed")`, the result is `"Slices.SErviNGSliCes"`, since
 * `"SErviNGSliCes"` is the strongest extension (its strength is -1).
 *
 * Example:
 * ```
 * strongestExtension("my_class", listOf("AA", "Be", "CC")) == "my_class.AA"
 * ```
 *
 * @param className the name of the class
 * @param extensions the names of the extensions; the list is not empty
 */
fun strongestExtension(className: String, extensions: List<String>): String {
    // maxBy returns the first element among those with the maximum value.
    val strongest = extensions.maxBy { strength(it) }
    return "$className.$strongest"
}

private fun strength(extension: String): Int =
    extension.count { it.isUpperCase() } - extension.count { it.isLowerCase() }
