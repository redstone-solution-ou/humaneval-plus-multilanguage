def render(case, args, expected) -> str:
    def int_slice(values):
        return "&[" + ", ".join(L.int(int(v)) for v in values) + "]"

    return f"check({case}, {int_slice(args[0])}, {int_slice(expected)})"
