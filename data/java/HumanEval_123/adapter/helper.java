static void check(int c, BigInteger n, List<BigInteger> expected) {
    List<BigInteger> result = Solution.getOddCollatz(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": getOddCollatz(" + n + ") returned " + result
                + ", expected " + expected);
    }
}
