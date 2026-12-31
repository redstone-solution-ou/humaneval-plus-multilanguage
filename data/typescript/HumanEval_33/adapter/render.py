def render(case, args, expected) -> str:
    def number(value):
        return L.float(value) if isinstance(value, float) else L.int(value)

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    return f"check({L.int(case)}, {array(args[0])}, {array(expected)})"
