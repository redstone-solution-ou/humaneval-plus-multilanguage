static void check(int c, long n, long[] expected) {
    long[] result = Solution.makeAPile(n);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
