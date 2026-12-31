static void check(int c, String s, String expected) {
    String result = Solution.decodeShift(s);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
