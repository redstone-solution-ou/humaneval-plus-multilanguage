def render(case, args, expected) -> str:
    def item(value):
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    def items(values):
        return "{" + ", ".join(item(v) for v in values) + "}"

    return f"check({L.int(case)}, {items(args[0])}, {items(expected)})"
