static void check(int c, String s, String expected) {
    String result = Solution.encrypt(s);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
