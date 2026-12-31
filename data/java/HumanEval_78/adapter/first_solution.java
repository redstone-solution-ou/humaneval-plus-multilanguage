public class Solution {

    /**
     * Counts the hexadecimal digits of a number that are primes.
     *
     * <p>The hexadecimal number is given as a string. A prime number, or a prime, is a
     * natural number greater than 1 that is not a product of two smaller natural numbers.
     * Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
     * Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
     * So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
     *
     * <p>Note: you may assume that the input is always a correct hexadecimal number or an
     * empty string, and that the symbols A, B, C, D, E, F are always uppercase.
     *
     * <p>Examples:
     * <pre>{@code
     * hexKey("AB")               // returns 1
     * hexKey("1077E")            // returns 2
     * hexKey("ABED1A33")         // returns 4
     * hexKey("123456789ABCDEF0") // returns 6
     * hexKey("2020")             // returns 2
     * }</pre>
     *
     * @param num the hexadecimal number, possibly empty
     * @return the number of digits of {@code num} that are primes
     */
    public static long hexKey(String num) {
        return num.chars().filter(Solution::isPrimeDigit).count();
    }

    private static boolean isPrimeDigit(int digit) {
        return "2357BD".indexOf(digit) >= 0;
    }
}
