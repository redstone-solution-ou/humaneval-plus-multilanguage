def render(case, args, expected) -> str:
    def int_list(values):
        # int(v) writes a Python bool as the integer 0 or 1.
        return "[" + ", ".join(L.int(int(v)) for v in values) + "]"

    return f"check({case}, {int_list(args[0])}, {int_list(expected)})"
