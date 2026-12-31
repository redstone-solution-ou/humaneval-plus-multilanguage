import java.util.List;

public class Solution {

    /**
     * Given a list of numbers, returns the sum of the squares of the numbers in the
     * list that are odd. Numbers that are negative or not integers are ignored.
     *
     * <p>Each element is either a {@code Long} (an integer) or a {@code Double}
     * (not an integer, even if its fractional part is zero, as in {@code 3.0}).
     *
     * <pre>{@code
     * doubleTheDifference(List.of(1L, 3L, 2L, 0L)) == 10  // 1 + 9 + 0 + 0
     * doubleTheDifference(List.of(-1L, -2L, 0L)) == 0
     * doubleTheDifference(List.of(9L, -2L)) == 81
     * doubleTheDifference(List.of(0L)) == 0
     * }</pre>
     *
     * @param numbers the list of numbers
     * @return the sum of the squares of the odd non-negative integers in the list,
     *         or 0 if the list is empty
     */
    public static long doubleTheDifference(List<Number> numbers) {
        long sum = 0;
        for (Number number : numbers) {
            if (number instanceof Long) {
                long value = number.longValue();
                if (value > 0 && value % 2 != 0) {
                    sum += value * value;
                }
            }
        }
        return sum;
    }
}
