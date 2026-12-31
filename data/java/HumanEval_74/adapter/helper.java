static void check(int c, List<String> lst1, List<String> lst2, List<String> expected) {
    List<String> result = Solution.totalMatch(new ArrayList<>(lst1), new ArrayList<>(lst2));
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
