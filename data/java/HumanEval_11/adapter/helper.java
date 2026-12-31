static void check(int c, String a, String b, String expected) {
    String result = Solution.stringXor(a, b);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
