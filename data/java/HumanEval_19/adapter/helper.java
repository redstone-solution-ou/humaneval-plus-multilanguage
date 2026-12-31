static void check(int c, String numbers, String expected) {
    String result = Solution.sortNumbers(numbers);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": sortNumbers returned \"" + result
                + "\", expected \"" + expected + "\"");
    }
}
