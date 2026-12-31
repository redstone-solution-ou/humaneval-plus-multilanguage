static void check(int c, Object a, Object b, Object expected) {
    Object result = Solution.compareOne(a, b);
    if (!matches(result, expected)) {
        throw new AssertionError("case " + c + ": got " + describe(result)
                + ", expected " + describe(expected));
    }
}

static boolean matches(Object result, Object expected) {
    if (Objects.equals(result, expected)) {
        return true;
    }
    if (result instanceof Double r && expected instanceof Double e) {
        return Double.isFinite(e) && Math.abs(r - e) <= 1e-06 + 1e-7 * Math.abs(e);
    }
    return false;
}

static String describe(Object value) {
    if (value == null) {
        return "null";
    }
    if (value instanceof String s) {
        return "\"" + s + "\" (String)";
    }
    return value + " (" + value.getClass().getSimpleName() + ")";
}
