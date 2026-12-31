def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return f"check({L.int(case)}, {array(args[0])}, {array(expected)})"
