def render(case, args, expected) -> str:
    def long_list(values):
        if not values:
            return "new List<long>()"
        return "new List<long> { " + ", ".join(L.long(v) for v in values) + " }"

    return f"Test.Check({case}, {long_list(args[0])}, {long_list(expected)})"
