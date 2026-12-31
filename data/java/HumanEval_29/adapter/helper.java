static void check(int c, List<String> strings, String prefix, List<String> expected) {
    List<String> result = Solution.filterByPrefix(new ArrayList<>(strings), prefix);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
