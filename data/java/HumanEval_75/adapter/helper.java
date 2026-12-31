static void check(int c, long a, boolean expected) {
    boolean result = Solution.isMultiplyPrime(a);
    if (result != expected) {
        throw new AssertionError("case " + c + ": isMultiplyPrime(" + a + ") returned " + result
                + ", expected " + expected);
    }
}
