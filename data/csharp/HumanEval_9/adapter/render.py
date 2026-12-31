def render(case, args, expected) -> str:
    def lst(values):
        return "new List<long> { " + ", ".join(L.long(v) for v in values) + " }"

    return f"Test.Check({case}, {lst(args[0])}, {lst(expected)})"
