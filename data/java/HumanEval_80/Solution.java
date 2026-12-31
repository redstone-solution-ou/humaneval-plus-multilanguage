public class Solution {

    /**
     * Checks whether the string {@code s} is happy.
     *
     * <p>A string is happy if its length is at least 3 and every 3 consecutive
     * letters are distinct.
     *
     * <p>For example:
     * <pre>{@code
     * isHappy("a")    // false
     * isHappy("aa")   // false
     * isHappy("abcd") // true
     * isHappy("aabb") // false
     * isHappy("adb")  // true
     * isHappy("xyy")  // false
     * }</pre>
     *
     * @param s the string to check
     * @return {@code true} if {@code s} is happy, {@code false} otherwise
     */
    public static boolean isHappy(String s) {
        int[] letters = s.codePoints().toArray();
        if (letters.length < 3) {
            return false;
        }
        for (int i = 2; i < letters.length; i++) {
            int a = letters[i - 2];
            int b = letters[i - 1];
            int c = letters[i];
            if (a == b || b == c || a == c) {
                return false;
            }
        }
        return true;
    }
}
