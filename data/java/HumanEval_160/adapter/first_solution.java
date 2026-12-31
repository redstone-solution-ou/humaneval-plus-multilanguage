import java.math.BigInteger;
import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Builds an algebraic expression from the given operators and operands, and returns the
     * value of this expression. The operator at index {@code i} stands between the operands at
     * indices {@code i} and {@code i + 1}.
     *
     * <p>The basic algebra operations:
     * <ul>
     *   <li>Addition ({@code "+"})
     *   <li>Subtraction ({@code "-"})
     *   <li>Multiplication ({@code "*"})
     *   <li>Floor division ({@code "//"})
     *   <li>Exponentiation ({@code "**"})
     * </ul>
     *
     * <p>The usual precedence applies: exponentiation binds tightest and is right-associative,
     * then come multiplication and floor division, then addition and subtraction, which are
     * all left-associative.
     *
     * <p>Example:
     * <pre>{@code
     * doAlgebra(List.of("+", "*", "-"), List.of(2L, 3L, 4L, 5L))
     *     // 2 + 3 * 4 - 5 => returns 9
     * }</pre>
     *
     * @param operators the operators; there is at least one, and there is exactly one fewer
     *                  than there are operands
     * @param operands  the operands, which are non-negative integers; there are at least two
     * @return the exact value of the expression
     */
    public static BigInteger doAlgebra(List<String> operators, List<Long> operands) {
        List<String> ops = new ArrayList<>(operators);
        List<BigInteger> values = new ArrayList<>();
        for (long operand : operands) {
            values.add(BigInteger.valueOf(operand));
        }

        // Exponentiation first, from right to left.
        for (int i = ops.size() - 1; i >= 0; i--) {
            if (ops.get(i).equals("**")) {
                BigInteger exponent = values.remove(i + 1);
                values.set(i, power(values.get(i), exponent));
                ops.remove(i);
            }
        }

        // Then the sum of the terms, from left to right.
        BigInteger sum = BigInteger.ZERO;
        BigInteger term = values.get(0);
        boolean subtract = false;
        for (int i = 0; i < ops.size(); i++) {
            BigInteger next = values.get(i + 1);
            String op = ops.get(i);
            switch (op) {
                case "*" -> term = term.multiply(next);
                // A term is never negative here, so truncation is the same as floor.
                case "//" -> term = term.divide(next);
                case "+", "-" -> {
                    sum = subtract ? sum.subtract(term) : sum.add(term);
                    term = next;
                    subtract = op.equals("-");
                }
                default -> throw new IllegalArgumentException("unknown operator: " + op);
            }
        }
        return subtract ? sum.subtract(term) : sum.add(term);
    }

    /** Returns base to the power exponent, also for huge exponents when the base is 0 or 1. */
    private static BigInteger power(BigInteger base, BigInteger exponent) {
        if (exponent.signum() == 0) {
            return BigInteger.ONE;
        }
        if (base.signum() == 0 || base.equals(BigInteger.ONE)) {
            return base;
        }
        return base.pow(exponent.intValueExact());
    }
}
