static void check(int c, Solution.Interval interval1, Solution.Interval interval2, String expected) {
    String result = Solution.intersection(interval1, interval2);
    if (!Objects.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
