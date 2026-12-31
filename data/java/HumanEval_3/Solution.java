import java.util.List;

public class Solution {

    /**
     * Given a list of deposit and withdrawal operations on a bank account that starts with a
     * zero balance, detects whether the balance of the account falls below zero at any point.
     *
     * <pre>{@code
     * belowZero(List.of(1L, 2L, 3L))       // false
     * belowZero(List.of(1L, 2L, -4L, 5L))  // true
     * }</pre>
     *
     * @param operations the operations in order; a positive value is a deposit and a negative
     *                   value is a withdrawal
     * @return {@code true} if the balance is below zero after any of the operations,
     *         {@code false} otherwise
     */
    public static boolean belowZero(List<Long> operations) {
        long balance = 0;
        for (long operation : operations) {
            balance += operation;
            if (balance < 0) {
                return true;
            }
        }
        return false;
    }
}
