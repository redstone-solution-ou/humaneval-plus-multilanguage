using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Given an array of basic algebra operators and an array of integers, builds the
    /// algebraic expression that places each operator between consecutive operands, and
    /// returns the evaluation of this expression.
    /// </summary>
    /// <remarks>
    /// The basic algebra operations:
    /// <list type="bullet">
    /// <item><description>Addition ("+")</description></item>
    /// <item><description>Subtraction ("-")</description></item>
    /// <item><description>Multiplication ("*")</description></item>
    /// <item><description>Floor division ("//")</description></item>
    /// <item><description>Exponentiation ("**")</description></item>
    /// </list>
    /// The usual precedence rules apply: exponentiation binds tightest and is
    /// right-associative, then multiplication and floor division, then addition and
    /// subtraction, which are evaluated from left to right.
    /// <para>
    /// The length of <paramref name="operators"/> is equal to the length of
    /// <paramref name="operands"/> minus one.
    /// </para>
    /// </remarks>
    /// <param name="operators">The operators; there is at least one.</param>
    /// <param name="operands">The non-negative integers; there are at least two.</param>
    /// <returns>The value of the expression.</returns>
    /// <example>
    /// <code>
    /// // 2 + 3 * 4 - 5 = 9
    /// Solution.DoAlgebra(["+", "*", "-"], [2, 3, 4, 5]); // returns 9
    /// </code>
    /// </example>
    public static BigInteger DoAlgebra(string[] operators, long[] operands)
    {
        int position = 0;
        BigInteger result = EvaluateTerm(operators, operands, ref position);
        while (position < operators.Length)
        {
            string op = operators[position++];
            BigInteger right = EvaluateTerm(operators, operands, ref position);
            result = op switch
            {
                "+" => result + right,
                "-" => result - right,
                _ => throw new ArgumentException($"Unknown operator: {op}", nameof(operators)),
            };
        }
        return result;
    }

    // Evaluates a chain of "*" and "//", from left to right.
    private static BigInteger EvaluateTerm(string[] operators, long[] operands, ref int position)
    {
        BigInteger result = EvaluatePower(operators, operands, ref position);
        while (position < operators.Length && operators[position] is "*" or "//")
        {
            string op = operators[position++];
            BigInteger right = EvaluatePower(operators, operands, ref position);
            // Both sides are non-negative, so truncated division is floor division.
            result = op == "*" ? result * right : BigInteger.Divide(result, right);
            if (position >= operators.Length)
            {
                break;
            }
        }
        return result;
    }

    // Evaluates a chain of "**", from right to left.
    private static BigInteger EvaluatePower(string[] operators, long[] operands, ref int position)
    {
        BigInteger value = operands[position];
        if (position >= operators.Length || operators[position] != "**")
        {
            return value;
        }
        position++;
        BigInteger exponent = EvaluatePower(operators, operands, ref position);
        if (exponent.IsZero)
        {
            return BigInteger.One;
        }
        // The exponent can be too large for an int when the base is 0 or 1.
        if (value.IsZero || value.IsOne)
        {
            return value;
        }
        return BigInteger.Pow(value, (int)exponent);
    }
}
