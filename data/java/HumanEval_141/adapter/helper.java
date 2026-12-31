static void check(int c, String fileName, String expected) {
    String actual = Solution.fileNameCheck(fileName);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
