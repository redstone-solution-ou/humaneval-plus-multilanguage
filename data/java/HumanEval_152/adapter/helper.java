static void check(int c, long[] game, long[] guess, long[] expected) {
    long[] result = Solution.compare(game, guess);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
