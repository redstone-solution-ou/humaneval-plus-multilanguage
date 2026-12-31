static void check(int c, long n, long[] expected) {
    List<Long> want = Arrays.stream(expected).boxed().toList();
    List<Long> result = Solution.countUpTo(n);
    if (!want.equals(result)) {
        throw new AssertionError("case " + c + ": countUpTo(" + n + ") returned " + result + ", expected " + want);
    }
}
