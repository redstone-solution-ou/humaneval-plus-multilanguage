def render(case, args, expected) -> str:
    def num(value):
        return L.int(value) if isinstance(value, int) else L.float(value)

    def array(values):
        return "[" + ", ".join(num(v) for v in values) + "]"

    return f"check({L.int(case)}, {array(args[0])}, {array(expected)})"
