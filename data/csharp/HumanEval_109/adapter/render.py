def render(case, args, expected) -> str:
    items = ", ".join(L.long(x) for x in args[0])
    arr = "new long[] { " + items + " }" if items else "new long[] { }"
    return "Check(" + L.int(case) + ", " + arr + ", " + L.bool(expected) + ")"
