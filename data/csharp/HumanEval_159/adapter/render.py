def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.long(v) for v in expected)
    array = "new long[] { " + items + " }" if items else "new long[0]"
    return "Check(" + ", ".join([
        L.int(case),
        L.long(number),
        L.long(need),
        L.long(remaining),
        array,
    ]) + ")"
