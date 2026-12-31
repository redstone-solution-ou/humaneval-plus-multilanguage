public class Solution {

    /**
     * Determines whether an array can be sorted in non-decreasing order using only right shifts.
     *
     * <p>We have an array {@code arr} of N integers {@code arr[0], arr[1], ..., arr[N - 1]}, in
     * random order. The following operation may be performed on the array any number of times
     * (including zero):
     *
     * <p>One right shift operation moves all elements of the array by one position to the right.
     * The last element of the array moves to the starting position, i.e. index 0.
     *
     * <p>If the array is empty, the result is {@code true}.
     *
     * <p>Note: the given array is guaranteed to have unique elements.
     *
     * <p>Examples:
     *
     * <pre>{@code
     * moveOneBall(new long[] {3, 4, 5, 1, 2}) == true
     * // By performing 2 right shift operations, non-decreasing order can be
     * // achieved for the given array.
     *
     * moveOneBall(new long[] {3, 5, 4, 1, 2}) == false
     * // It is not possible to get non-decreasing order for the given array by
     * // performing any number of right shift operations.
     * }</pre>
     *
     * @param arr the array of unique integers
     * @return {@code true} if the sorted array can be obtained with right shift operations only,
     *     {@code false} otherwise
     */
    public static boolean moveOneBall(long[] arr) {
        // A rotation of a sorted array has at most one descent, counted cyclically.
        int descents = 0;
        for (int i = 0; i < arr.length; i++) {
            if (arr[i] > arr[(i + 1) % arr.length]) {
                descents++;
            }
        }
        return descents <= 1;
    }
}
