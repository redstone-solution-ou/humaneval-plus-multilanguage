public class Solution {

    private static final int SHIFT = 2 * 2;

    /**
     * Returns the given string encrypted by rotating the alphabet.
     *
     * <p>The alphabet is rotated so that each letter shifts down by two
     * multiplied by two places (4 places), wrapping around from {@code 'z'}
     * to {@code 'a'}. Only the lowercase letters {@code 'a'} to {@code 'z'}
     * are shifted; every other character is left unchanged.
     *
     * <p>For example:
     * <pre>{@code
     * encrypt("hi")        returns "lm"
     * encrypt("asdfghjkl") returns "ewhjklnop"
     * encrypt("gf")        returns "kj"
     * encrypt("et")        returns "ix"
     * }</pre>
     *
     * @param s the string to encrypt
     * @return the encrypted string
     */
    public static String encrypt(String s) {
        StringBuilder out = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            out.append(rotate(s.charAt(i)));
        }
        return out.toString();
    }

    private static char rotate(char c) {
        if (c < 'a' || c > 'z') {
            return c;
        }
        return (char) ('a' + (c - 'a' + SHIFT) % 26);
    }
}
