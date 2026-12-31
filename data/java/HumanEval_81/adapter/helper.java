static void check(int c, List<Double> grades, List<String> expected) {
    List<String> actual = Solution.numericalLetterGrade(grades);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
