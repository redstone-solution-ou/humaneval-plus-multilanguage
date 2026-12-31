    static void check(int c, String test, Map<String, Long> expected) {
        Map<String, Long> result = Solution.histogram(test);
        if (!expected.equals(result)) {
            throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
        }
    }
