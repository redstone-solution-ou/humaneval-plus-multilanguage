static void check(int c, long[] arr, long k, long expected) {
    long result = Solution.addElements(arr, k);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
