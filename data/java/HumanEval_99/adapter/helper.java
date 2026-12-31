static void check(int c, String value, BigInteger expected) {
    BigInteger result = Solution.closestInteger(value);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
