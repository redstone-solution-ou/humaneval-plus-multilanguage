static void check(int c, String date, boolean expected) {
    boolean result = Solution.validDate(date);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
