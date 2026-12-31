import java.util.Arrays;

public class Solution {

    /**
     * Returns the median of the elements in the given array.
     *
     * <p>The elements are not necessarily sorted. If the array has an even number of
     * elements, the median is the mean of the two middle elements in sorted order.
     *
     * <pre>{@code
     * median(new double[] {3, 1, 2, 4, 5})            // returns 3.0
     * median(new double[] {-10, 4, 6, 1000, 10, 20})  // returns 8.0
     * }</pre>
     *
     * @param numbers a non-empty array of numbers
     * @return the median of the numbers
     */
    public static double median(double[] numbers) {
        double[] sorted = numbers.clone();
        Arrays.sort(sorted);
        int middle = sorted.length / 2;
        if (sorted.length % 2 == 1) {
            return sorted[middle];
        }
        return (sorted[middle - 1] + sorted[middle]) / 2.0;
    }
}
