static void check(int c, String message, String expected) {
    String result = Solution.encode(message);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
