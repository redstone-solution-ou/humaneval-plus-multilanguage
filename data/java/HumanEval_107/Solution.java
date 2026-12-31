public class Solution {

    /**
     * The number of even and odd integer palindromes in a range.
     *
     * @param even the number of even integer palindromes
     * @param odd the number of odd integer palindromes
     */
    public record PalindromeCounts(long even, long odd) {
    }

    /**
     * Given a positive integer {@code n}, returns the number of even and odd integer
     * palindromes that fall within the range from 1 to {@code n}, inclusive.
     *
     * <p>Example 1:
     * <pre>{@code
     * evenOddPalindrome(3) // returns new PalindromeCounts(1, 2)
     * }</pre>
     * The integer palindromes are 1, 2, 3. One of them is even, and two of them are odd.
     *
     * <p>Example 2:
     * <pre>{@code
     * evenOddPalindrome(12) // returns new PalindromeCounts(4, 6)
     * }</pre>
     * The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are even,
     * and six of them are odd.
     *
     * @param n the inclusive upper bound of the range, with {@code 1 <= n <= 1000}
     * @return the number of even and the number of odd integer palindromes
     */
    public static PalindromeCounts evenOddPalindrome(long n) {
        long even = 0;
        long odd = 0;
        for (long i = 1; i <= n; i++) {
            if (isPalindrome(i)) {
                if (i % 2 == 0) {
                    even++;
                } else {
                    odd++;
                }
            }
        }
        return new PalindromeCounts(even, odd);
    }

    private static boolean isPalindrome(long value) {
        long reversed = 0;
        for (long rest = value; rest > 0; rest /= 10) {
            reversed = reversed * 10 + rest % 10;
        }
        return reversed == value;
    }
}
