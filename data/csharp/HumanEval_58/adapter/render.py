def render(case, args, expected) -> str:
    def lst(values):
        return "[" + ", ".join(L.long(v) for v in values) + "]"

    l1, l2 = args
    return f"Check({case}, {lst(l1)}, {lst(l2)}, {lst(expected)})"
