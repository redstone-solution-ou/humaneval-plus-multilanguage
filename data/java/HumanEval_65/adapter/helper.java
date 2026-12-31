static void check(int c, long x, long shift, String expected) {
    String result = Solution.circularShift(x, shift);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
