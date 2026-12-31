static void check(int c, String string, String expected) {
    String result = Solution.makePalindrome(string);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
