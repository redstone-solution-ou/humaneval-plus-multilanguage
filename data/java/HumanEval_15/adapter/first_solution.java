import java.util.stream.Collectors;
import java.util.stream.LongStream;

public class Solution {

    /**
     * Returns a string containing the space-delimited numbers from 0 up to {@code n}, inclusive.
     *
     * <pre>{@code
     * stringSequence(0) // returns "0"
     * stringSequence(5) // returns "0 1 2 3 4 5"
     * }</pre>
     *
     * @param n the last number of the sequence
     * @return the numbers from 0 to {@code n}, separated by single spaces
     */
    public static String stringSequence(long n) {
        return LongStream.rangeClosed(0, n)
                .mapToObj(Long::toString)
                .collect(Collectors.joining(" "));
    }
}
