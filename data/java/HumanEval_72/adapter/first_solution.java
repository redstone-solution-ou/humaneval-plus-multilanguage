public class Solution {

    /**
     * Returns {@code true} if the object {@code q} will fly, and {@code false} otherwise.
     *
     * <p>The object {@code q} will fly if it is balanced (it is a palindromic array) and the sum
     * of its elements is less than or equal to the maximum possible weight {@code w}.
     *
     * <p>Examples:
     *
     * <pre>{@code
     * willItFly(new long[] {1, 2}, 5) // false
     * // 1+2 is less than the maximum possible weight, but it's unbalanced.
     *
     * willItFly(new long[] {3, 2, 3}, 1) // false
     * // it's balanced, but 3+2+3 is more than the maximum possible weight.
     *
     * willItFly(new long[] {3, 2, 3}, 9) // true
     * // 3+2+3 is less than the maximum possible weight, and it's balanced.
     *
     * willItFly(new long[] {3}, 5) // true
     * // 3 is less than the maximum possible weight, and it's balanced.
     * }</pre>
     *
     * @param q the elements of the object
     * @param w the maximum possible weight
     * @return whether the object will fly
     */
    public static boolean willItFly(long[] q, long w) {
        return isPalindrome(q) && sum(q) <= w;
    }

    private static boolean isPalindrome(long[] values) {
        for (int i = 0, j = values.length - 1; i < j; i++, j--) {
            if (values[i] != values[j]) {
                return false;
            }
        }
        return true;
    }

    private static long sum(long[] values) {
        long total = 0;
        for (long value : values) {
            total += value;
        }
        return total;
    }
}
