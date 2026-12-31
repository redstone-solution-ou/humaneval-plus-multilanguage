def render(case, args, expected) -> str:
    def float_list(values):
        return "[" + ", ".join(L.float(v) for v in values) + "]"

    return f"check({L.int(case)}, {float_list(args[0])}, {float_list(expected)})"
