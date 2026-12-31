#include <stddef.h>
#include <stdlib.h>

/**
 * Finds the strongest extension of a class.
 *
 * You are given the name of a class and an array of extension names. The
 * extensions are to be used to load additional classes to the class. The
 * strength of an extension is CAP - SM, where CAP is the number of uppercase
 * letters in the extension's name and SM is the number of lowercase letters
 * in the extension's name.
 *
 * Find the strongest extension and return a string in this format:
 * ClassName.StrongestExtensionName
 *
 * If two or more extensions have the same strength, choose the one that comes
 * first in the array.
 *
 * For example, given the class "Slices" and the extensions
 * {"SErviNGSliCes", "Cheese", "StuFfed"}, the result is
 * "Slices.SErviNGSliCes", since "SErviNGSliCes" is the strongest extension
 * (its strength is -1).
 *
 * Example:
 *   const char *extensions[] = {"AA", "Be", "CC"};
 *   strongest_extension("my_class", extensions, 3) returns "my_class.AA"
 *
 * @param class_name  the name of the class, a null-terminated string
 * @param extensions  the extension names, null-terminated strings
 * @param count       the number of extensions, at least 1
 * @return a null-terminated string allocated with malloc; the caller must
 *         release it with free
 */
char *strongest_extension(const char *class_name, const char *const extensions[], size_t count)
{
    (void)class_name;
    (void)extensions;
    (void)count;
    return NULL;
}
