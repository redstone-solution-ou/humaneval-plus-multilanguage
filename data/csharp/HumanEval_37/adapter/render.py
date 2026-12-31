def render(case, args, expected) -> str:
    l = args[0]
    is_float = any(isinstance(v, float) for v in list(l) + list(expected))

    def lit(items):
        if is_float:
            return "new List<double> { " + ", ".join(L.double(v) for v in items) + " }"
        return "new List<long> { " + ", ".join(L.long(v) for v in items) + " }"

    return f"Check({case}, {lit(l)}, {lit(expected)})"
