public static class Solution
{
    /// <summary>
    /// You are given a list of integers.
    /// You need to find the largest prime value and return the sum of its digits.
    /// </summary>
    /// <example>
    /// <code>
    /// Skjkasdkd([0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3]) // returns 10
    /// Skjkasdkd([1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1]) // returns 25
    /// Skjkasdkd([1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3]) // returns 13
    /// Skjkasdkd([0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6]) // returns 11
    /// Skjkasdkd([0, 81, 12, 3, 1, 21]) // returns 3
    /// Skjkasdkd([0, 8, 1, 2, 1, 7]) // returns 7
    /// </code>
    /// </example>
    public static long Skjkasdkd(IReadOnlyList<long> lst)
    {
        long largest = 0;
        foreach (long value in lst)
        {
            if (value > largest && IsPrime(value))
            {
                largest = value;
            }
        }

        long sum = 0;
        for (long rest = largest; rest > 0; rest /= 10)
        {
            sum += rest % 10;
        }

        return sum;
    }

    private static bool IsPrime(long n)
    {
        if (n < 2)
        {
            return false;
        }

        if (n % 2 == 0)
        {
            return n == 2;
        }

        // Comparing with n / i avoids the overflow of i * i.
        for (long i = 3; i <= n / i; i += 2)
        {
            if (n % i == 0)
            {
                return false;
            }
        }

        return true;
    }
}
