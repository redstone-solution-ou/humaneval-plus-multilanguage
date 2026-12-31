def render(case, args, expected) -> str:
    items = ", ".join(L.long(x) for x in expected)
    array = "new long[] { " + items + " }" if items else "new long[] { }"
    return f"Check({case}, {L.str(args[0])}, {array})"
