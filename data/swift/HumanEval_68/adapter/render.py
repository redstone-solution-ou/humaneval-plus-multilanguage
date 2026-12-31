def render(case, args, expected) -> str:
    def int_array(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return f"check({L.int(case)}, {int_array(args[0])}, {int_array(expected)})"
