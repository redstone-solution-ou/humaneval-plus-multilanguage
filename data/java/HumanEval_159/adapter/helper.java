static void check(int c, long number, long need, long remaining, long[] expected) {
    long[] result = Solution.eat(number, need, remaining);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
