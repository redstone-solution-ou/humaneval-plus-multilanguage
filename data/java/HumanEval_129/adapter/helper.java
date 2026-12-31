static void check(int c, long[][] grid, long k, long[] expected) {
    long[] result = Solution.minPath(grid, k);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
