import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class Solution {

    private static final Pattern NUMBER = Pattern.compile("[0-9]+");

    /**
     * Returns the number of mangoes in a basket of apples, oranges and mangoes.
     *
     * <p>The string gives the number of apples and the number of oranges in the basket, and
     * {@code n} is the total number of fruits in the basket. All the fruits that are neither
     * apples nor oranges are mangoes.
     *
     * <p>Examples:
     * <pre>{@code
     * fruitDistribution("5 apples and 6 oranges", 19)    // 19 - 5 - 6 = 8
     * fruitDistribution("0 apples and 1 oranges", 3)     // 3 - 0 - 1 = 2
     * fruitDistribution("2 apples and 3 oranges", 100)   // 100 - 2 - 3 = 95
     * fruitDistribution("100 apples and 1 oranges", 120) // 120 - 100 - 1 = 19
     * }</pre>
     *
     * @param s a description of the form {@code "<count> apples and <count> oranges"}
     * @param n the total number of fruits in the basket
     * @return the number of mangoes in the basket
     */
    public static long fruitDistribution(String s, long n) {
        long mangoes = n;
        Matcher matcher = NUMBER.matcher(s);
        while (matcher.find()) {
            mangoes -= Long.parseLong(matcher.group());
        }
        return mangoes;
    }
}
