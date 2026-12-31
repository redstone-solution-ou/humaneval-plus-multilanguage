public class Solution {

    /**
     * Returns the {@code n}-th Fibonacci number.
     *
     * <pre>{@code
     * fib(10) // returns 55
     * fib(1)  // returns 1
     * fib(8)  // returns 21
     * }</pre>
     */
    public static long fib(long n) {
        long current = 0;
        long next = 1;
        for (long i = 0; i < n; i++) {
            long sum = current + next;
            current = next;
            next = sum;
        }
        return current;
    }
}
