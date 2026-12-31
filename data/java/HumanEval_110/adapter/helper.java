static void check(int c, long[] lst1, long[] lst2, String expected) {
    String result = Solution.exchange(lst1, lst2);
    if (!Objects.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
