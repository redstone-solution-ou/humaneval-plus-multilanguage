def render(case, args, expected) -> str:
    items = ", ".join(L.long(x) for x in args[0])
    numbers = "new long[] { " + items + " }" if items else "new long[] { }"
    return f"Check({case}, {numbers}, {L.bigint(expected)})"
