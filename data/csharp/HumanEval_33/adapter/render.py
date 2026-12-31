def render(case, args, expected) -> str:
    def lst(values):
        if not values:
            return "new List<long>()"
        return "new List<long> { " + ", ".join(L.long(v) for v in values) + " }"

    return f"Check({case}, {lst(args[0])}, {lst(expected)})"
