static void check(int c, long[] arr, boolean expected) {
    boolean result = Solution.moveOneBall(arr);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
