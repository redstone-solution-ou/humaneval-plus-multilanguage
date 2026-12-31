import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

public class Solution {

    private static final List<String> WORDS = List.of(
            "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine");

    /**
     * Sorts the number words of a space-delimited string.
     *
     * <p>The input is a space-delimited string of number words from {@code "zero"} to
     * {@code "nine"}. The valid words are {@code "zero"}, {@code "one"}, {@code "two"},
     * {@code "three"}, {@code "four"}, {@code "five"}, {@code "six"}, {@code "seven"},
     * {@code "eight"} and {@code "nine"}.
     *
     * <p>Example:
     * <pre>{@code
     * sortNumbers("three one five") // returns "one three five"
     * }</pre>
     *
     * @param numbers the space-delimited number words, possibly empty
     * @return the string with the numbers sorted from smallest to largest
     */
    public static String sortNumbers(String numbers) {
        return Arrays.stream(numbers.split(" "))
                .filter(word -> !word.isEmpty())
                .sorted(Comparator.comparingInt(WORDS::indexOf))
                .collect(Collectors.joining(" "));
    }
}
