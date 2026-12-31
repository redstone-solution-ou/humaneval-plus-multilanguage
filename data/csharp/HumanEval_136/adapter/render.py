def render(case, args, expected) -> str:
    def opt(value):
        return L.null() if value is None else L.long(value)

    numbers = "new long[] { " + ", ".join(L.long(x) for x in args[0]) + " }"
    result = "(" + ", ".join(opt(x) for x in expected) + ")"
    return f"Test.Check({case}, {numbers}, {result})"
