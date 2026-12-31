import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class Solution {

    private static final BigInteger THREE = BigInteger.valueOf(3);

    /**
     * Returns the odd numbers in the Collatz sequence of a positive integer, in increasing order.
     *
     * <p>The Collatz conjecture is a conjecture in mathematics that concerns a sequence defined
     * as follows: start with any positive integer {@code n}. Then each term is obtained from the
     * previous term as follows: if the previous term is even, the next term is one half of the
     * previous term. If the previous term is odd, the next term is 3 times the previous term
     * plus 1. The conjecture is that no matter what the value of {@code n}, the sequence will
     * always reach 1. The sequence ends at the first 1.
     *
     * <p>Notes:
     * <ul>
     *   <li>The Collatz sequence of 1 is {@code [1]}.</li>
     *   <li>The returned list is sorted in increasing order.</li>
     *   <li>The input and the terms of the sequence may exceed the range of {@code long}.</li>
     * </ul>
     *
     * <p>For example:
     * <pre>{@code
     * getOddCollatz(BigInteger.valueOf(5)) // returns [1, 5]
     * }</pre>
     * The Collatz sequence for 5 is {@code [5, 16, 8, 4, 2, 1]}, so the odd numbers are only 1
     * and 5.
     *
     * @param n the positive integer that starts the sequence
     * @return the odd numbers of the sequence, sorted in increasing order
     */
    public static List<BigInteger> getOddCollatz(BigInteger n) {
        List<BigInteger> odds = new ArrayList<>();
        BigInteger term = n;
        while (!term.equals(BigInteger.ONE)) {
            if (term.testBit(0)) {
                odds.add(term);
                term = term.multiply(THREE).add(BigInteger.ONE);
            } else {
                term = term.shiftRight(1);
            }
        }
        odds.add(BigInteger.ONE);
        Collections.sort(odds);
        return odds;
    }
}
