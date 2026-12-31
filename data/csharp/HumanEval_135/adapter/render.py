def render(case, args, expected) -> str:
    items = ", ".join(L.double(x) for x in args[0])
    arr = "new double[] { " + items + " }"
    return f"Check({case}, {arr}, {L.long(expected)})"
