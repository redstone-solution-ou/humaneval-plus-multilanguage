import java.util.List;

public class Solution {

    /**
     * Finds the strongest extension of a class.
     *
     * <p>You are given the name of a class and a list of extensions. The extensions are to be
     * used to load additional classes to the class. The strength of an extension is defined as
     * follows: let CAP be the number of uppercase letters in the extension's name, and let SM be
     * the number of lowercase letters in the extension's name; the strength is the difference
     * CAP - SM.
     *
     * <p>Find the strongest extension and return a string in this format:
     * {@code ClassName.StrongestExtensionName}. If two or more extensions have the same strength,
     * choose the one that comes first in the list.
     *
     * <p>For example, given the class {@code "Slices"} and the extensions
     * {@code ["SErviNGSliCes", "Cheese", "StuFfed"]}, return {@code "Slices.SErviNGSliCes"},
     * since {@code "SErviNGSliCes"} is the strongest extension (its strength is -1).
     *
     * <p>Example:
     * <pre>{@code
     * strongestExtension("my_class", List.of("AA", "Be", "CC")) // returns "my_class.AA"
     * }</pre>
     *
     * @param className the name of the class
     * @param extensions the names of the extensions, a non-empty list
     * @return the class name and the name of the strongest extension, joined by a dot
     */
    public static String strongestExtension(String className, List<String> extensions) {
        String strongest = extensions.get(0);
        long best = strength(strongest);
        for (String extension : extensions) {
            long current = strength(extension);
            if (current > best) {
                best = current;
                strongest = extension;
            }
        }
        return className + "." + strongest;
    }

    private static long strength(String extension) {
        long upper = extension.codePoints().filter(Character::isUpperCase).count();
        long lower = extension.codePoints().filter(Character::isLowerCase).count();
        return upper - lower;
    }
}
