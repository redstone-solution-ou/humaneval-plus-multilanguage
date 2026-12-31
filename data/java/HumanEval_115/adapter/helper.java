static void check(int c, long[][] grid, long capacity, long expected) {
    long result = Solution.maxFill(grid, capacity);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
