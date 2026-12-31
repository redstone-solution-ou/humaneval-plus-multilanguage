static void check(int c, List<String> operators, List<Long> operands, BigInteger expected) {
    BigInteger result = Solution.doAlgebra(operators, operands);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
