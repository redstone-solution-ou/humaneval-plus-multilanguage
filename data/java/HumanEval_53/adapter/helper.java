static void check(int c, BigInteger x, BigInteger y, BigInteger expected) {
    BigInteger result = Solution.add(x, y);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
