import java.util.*;

public class Solution {

    private static final String[] NAMES = {
        "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"
    };

    /**
     * Given an array of integers, sorts the integers that are between 1 and 9 inclusive,
     * reverses the resulting array, and then replaces each digit by its corresponding name from
     * "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
     *
     * <p>For example:
     * <pre>{@code
     * arr = {2, 1, 1, 4, 5, 8, 2, 3}
     *     -> sort arr    -> {1, 1, 2, 2, 3, 4, 5, 8}
     *     -> reverse arr -> {8, 5, 4, 3, 2, 2, 1, 1}
     * byLength(arr) returns ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
     * }</pre>
     *
     * <p>If the array is empty, returns an empty list:
     * <pre>{@code
     * arr = {}
     * byLength(arr) returns []
     * }</pre>
     *
     * <p>If the array has any strange number, ignores it:
     * <pre>{@code
     * arr = {1, -1, 55}
     *     -> sort arr    -> {-1, 1, 55}
     *     -> reverse arr -> {55, 1, -1}
     * byLength(arr) returns ["One"]
     * }</pre>
     *
     * @param arr the integers to process
     * @return the names of the digits from 1 to 9 in {@code arr}, from the largest to the smallest
     */
    public static List<String> byLength(long[] arr) {
        int[] counts = new int[10];
        for (long value : arr) {
            if (value >= 1 && value <= 9) {
                counts[(int) value]++;
            }
        }
        List<String> result = new ArrayList<>();
        for (int digit = 9; digit >= 1; digit--) {
            for (int i = 0; i < counts[digit]; i++) {
                result.add(NAMES[digit - 1]);
            }
        }
        return result;
    }
}
