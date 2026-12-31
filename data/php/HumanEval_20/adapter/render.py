def render(case, args, expected) -> str:
    def floats(values):
        return "[" + ", ".join(L.float(v) for v in values) + "]"

    return f"test_check({L.int(case)}, {floats(args[0])}, {floats(expected)})"
