static void check(int c, long[] arr, long expected) {
    long result = Solution.smallestChange(arr);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
