static void check(int c, long number, String expected) {
    String result = Solution.intToMiniRoman(number);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
