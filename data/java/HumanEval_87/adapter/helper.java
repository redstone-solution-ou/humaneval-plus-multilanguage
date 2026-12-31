static void check(int c, long[][] lst, long x, List<Solution.Coordinate> expected) {
    List<Solution.Coordinate> result = Solution.getRow(lst, x);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
