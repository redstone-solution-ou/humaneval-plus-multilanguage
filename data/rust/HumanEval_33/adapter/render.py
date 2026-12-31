def render(case, args, expected) -> str:
    def int_slice(items):
        return "&[" + ", ".join(L.int(v) for v in items) + "]"

    return f"check({case}, {int_slice(args[0])}, {int_slice(expected)})"
