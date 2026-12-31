static boolean sameElement(Object result, Object expected) {
    if (expected instanceof Double e && result instanceof Double r) {
        return e.equals(r) || Math.abs(r - e) <= 1e-06 + 1e-7 * Math.abs(e);
    }
    return expected.equals(result);
}

static boolean sameList(List<?> result, List<?> expected) {
    if (result == null || result.size() != expected.size()) {
        return false;
    }
    for (int i = 0; i < expected.size(); i++) {
        if (!sameElement(result.get(i), expected.get(i))) {
            return false;
        }
    }
    return true;
}

static <T extends Comparable<? super T>> void check(int c, List<T> list, List<T> expected) {
    List<T> result = Solution.unique(new ArrayList<>(list));
    if (!sameList(result, expected)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
