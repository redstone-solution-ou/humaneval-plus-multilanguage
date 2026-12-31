import java.util.Arrays;

public class Solution {

    /**
     * Finds the largest prime value in an array of integers and returns the sum of its digits.
     *
     * <p>Examples:
     * <pre>{@code
     * largestPrimeDigitSum(new long[] {0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3}) // returns 10
     * largestPrimeDigitSum(new long[] {1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1}) // returns 25
     * largestPrimeDigitSum(new long[] {1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3}) // returns 13
     * largestPrimeDigitSum(new long[] {0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6}) // returns 11
     * largestPrimeDigitSum(new long[] {0, 81, 12, 3, 1, 21}) // returns 3
     * largestPrimeDigitSum(new long[] {0, 8, 1, 2, 1, 7}) // returns 7
     * }</pre>
     *
     * @param numbers the integers to search, with at least one prime among them
     * @return the sum of the decimal digits of the largest prime in {@code numbers}
     */
    public static long largestPrimeDigitSum(long[] numbers) {
        long[] sorted = numbers.clone();
        Arrays.sort(sorted);
        for (int i = sorted.length - 1; i >= 0; i--) {
            if (isPrime(sorted[i])) {
                return digitSum(sorted[i]);
            }
        }
        throw new IllegalArgumentException("numbers contains no prime");
    }

    private static boolean isPrime(long n) {
        if (n < 2) {
            return false;
        }
        if (n % 2 == 0) {
            return n == 2;
        }
        for (long d = 3; d <= n / d; d += 2) {
            if (n % d == 0) {
                return false;
            }
        }
        return true;
    }

    private static long digitSum(long n) {
        long sum = 0;
        for (long rest = n; rest > 0; rest /= 10) {
            sum += rest % 10;
        }
        return sum;
    }
}
