public class Solution {

    /**
     * Encodes a message by swapping the case of all letters and replacing each
     * vowel in the message with the letter that appears 2 places ahead of that
     * vowel in the English alphabet. Spaces are left unchanged.
     *
     * <p>Assume that the message contains only letters and spaces.
     *
     * <p>Examples:
     * <pre>{@code
     * encode("test")              // returns "TGST"
     * encode("This is a message") // returns "tHKS KS C MGSSCGG"
     * }</pre>
     *
     * @param message the message to encode
     * @return the encoded message
     */
    public static String encode(String message) {
        StringBuilder encoded = new StringBuilder(message.length());
        for (int i = 0; i < message.length(); i++) {
            char swapped = swapCase(message.charAt(i));
            encoded.append(isVowel(swapped) ? (char) (swapped + 2) : swapped);
        }
        return encoded.toString();
    }

    private static char swapCase(char ch) {
        if (Character.isUpperCase(ch)) {
            return Character.toLowerCase(ch);
        }
        if (Character.isLowerCase(ch)) {
            return Character.toUpperCase(ch);
        }
        return ch;
    }

    private static boolean isVowel(char ch) {
        return "aeiouAEIOU".indexOf(ch) >= 0;
    }
}
