public class Solution {

    /**
     * Performs a binary XOR on two strings that consist only of the characters
     * {@code '0'} and {@code '1'}, and returns the result as a string as well.
     *
     * <p>Example:
     * <pre>{@code
     * stringXor("010", "110") // returns "100"
     * }</pre>
     *
     * @param a the first binary string
     * @param b the second binary string
     * @return the binary string that holds the XOR of {@code a} and {@code b}
     */
    public static String stringXor(String a, String b) {
        int length = Math.min(a.length(), b.length());
        StringBuilder result = new StringBuilder(length);
        for (int i = 0; i < length; i++) {
            result.append(a.charAt(i) == b.charAt(i) ? '0' : '1');
        }
        return result.toString();
    }
}
