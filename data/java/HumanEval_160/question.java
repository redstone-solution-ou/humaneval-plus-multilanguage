import java.math.BigInteger;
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
        throw new UnsupportedOperationException("not implemented");
    }
}
