def render(case, args, expected) -> str:
    arr = "new long[] { " + ", ".join(L.long(x) for x in args[0]) + " }"
    want = L.null() if expected is None else L.long(expected)
    return f"Check({case}, {arr}, {want})"
