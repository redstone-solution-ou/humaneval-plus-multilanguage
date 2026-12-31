static void check(int c, String num, long expected) {
    long result = Solution.hexKey(num);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
