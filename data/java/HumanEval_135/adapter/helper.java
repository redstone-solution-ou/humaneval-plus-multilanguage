static void check(int c, double[] arr, long expected) {
    long result = Solution.canArrange(arr);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
