import java.util.Arrays;
import java.util.OptionalLong;

public class Solution {

    /**
     * The largest negative integer and the smallest positive integer of an array.
     *
     * @param largestNegative  the largest negative integer, or empty if there is none
     * @param smallestPositive the smallest positive integer, or empty if there is none
     */
    public record Extremes(OptionalLong largestNegative, OptionalLong smallestPositive) {}

    /**
     * Finds the largest of the negative integers and the smallest of the positive
     * integers in an array. If there are no negative or no positive integers, the
     * corresponding component of the result is {@link OptionalLong#empty()}.
     *
     * <p>Examples:
     * <pre>{@code
     * largestSmallestIntegers(new long[] {2, 4, 1, 3, 5, 7})
     *     // returns new Extremes(OptionalLong.empty(), OptionalLong.of(1))
     * largestSmallestIntegers(new long[] {})
     *     // returns new Extremes(OptionalLong.empty(), OptionalLong.empty())
     * largestSmallestIntegers(new long[] {0})
     *     // returns new Extremes(OptionalLong.empty(), OptionalLong.empty())
     * }</pre>
     *
     * @param numbers the integers to search, possibly empty
     * @return the largest negative and the smallest positive integer
     */
    public static Extremes largestSmallestIntegers(long[] numbers) {
        OptionalLong largestNegative = Arrays.stream(numbers).filter(n -> n < 0).max();
        OptionalLong smallestPositive = Arrays.stream(numbers).filter(n -> n > 0).min();
        return new Extremes(largestNegative, smallestPositive);
    }
}
