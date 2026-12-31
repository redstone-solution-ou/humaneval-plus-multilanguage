def render(case, args, expected) -> str:
    items = ", ".join(L.long(v) for v in args[0])
    array = "new long[] { " + items + " }"
    return f"Check({case}, {array}, {L.bool(expected)})"
