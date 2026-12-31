static void check(int c, String planet1, String planet2, List<String> expected) {
    List<String> result = Solution.planetsBetween(planet1, planet2);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
