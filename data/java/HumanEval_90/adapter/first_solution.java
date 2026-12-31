import java.util.Arrays;
import java.util.OptionalLong;

public class Solution {

    /**
     * Returns the 2nd smallest element of the given array of integers.
     * Equal elements count only once, so the result is the 2nd smallest distinct value.
     *
     * <p>Examples:
     * <pre>{@code
     * nextSmallest(new long[] {1, 2, 3, 4, 5}) // returns OptionalLong.of(2)
     * nextSmallest(new long[] {5, 1, 4, 3, 2}) // returns OptionalLong.of(2)
     * nextSmallest(new long[] {})              // returns OptionalLong.empty()
     * nextSmallest(new long[] {1, 1})          // returns OptionalLong.empty()
     * }</pre>
     *
     * @param numbers the integers to search, possibly empty
     * @return the 2nd smallest element, or an empty {@code OptionalLong} if there is no such element
     */
    public static OptionalLong nextSmallest(long[] numbers) {
        return Arrays.stream(numbers)
                .distinct()
                .sorted()
                .skip(1)
                .findFirst();
    }
}
