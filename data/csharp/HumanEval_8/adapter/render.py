def render(case, args, expected) -> str:
    numbers = ", ".join(L.long(v) for v in args[0])
    array = "new long[] { " + numbers + " }" if numbers else "new long[] { }"
    result = "(" + ", ".join(L.long(v) for v in expected) + ")"
    return f"Check({case}, {array}, {result})"
