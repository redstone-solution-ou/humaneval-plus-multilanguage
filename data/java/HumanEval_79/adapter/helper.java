static void check(int c, BigInteger decimal, String expected) {
    String result = Solution.decimalToBinary(decimal);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
