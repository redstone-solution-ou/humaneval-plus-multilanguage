#include <ctype.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/* Returns the number of uppercase letters minus the number of lowercase ones. */
static int64_t extension_strength(const char *name)
{
    int64_t strength = 0;
    for (const char *p = name; *p != '\0'; p++) {
        unsigned char ch = (unsigned char)*p;
        if (isupper(ch)) {
            strength++;
        } else if (islower(ch)) {
            strength--;
        }
    }
    return strength;
}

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
    if (count == 0) {
        return NULL;
    }

    const char *best = extensions[0];
    int64_t best_strength = extension_strength(best);
    for (size_t i = 1; i < count; i++) {
        int64_t strength = extension_strength(extensions[i]);
        if (strength > best_strength) {
            best = extensions[i];
            best_strength = strength;
        }
    }

    size_t class_len = strlen(class_name);
    size_t best_len = strlen(best);
    char *result = malloc(class_len + best_len + 2);
    if (result == NULL) {
        return NULL;
    }
    memcpy(result, class_name, class_len);
    result[class_len] = '.';
    memcpy(result + class_len + 1, best, best_len + 1);
    return result;
}
