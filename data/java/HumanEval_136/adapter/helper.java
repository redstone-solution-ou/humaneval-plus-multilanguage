static OptionalLong toOptional(Long value) {
    return value == null ? OptionalLong.empty() : OptionalLong.of(value);
}

static void check(int c, long[] numbers, Long largestNegative, Long smallestPositive) {
    Solution.Extremes expected =
            new Solution.Extremes(toOptional(largestNegative), toOptional(smallestPositive));
    Solution.Extremes result = Solution.largestSmallestIntegers(numbers);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
