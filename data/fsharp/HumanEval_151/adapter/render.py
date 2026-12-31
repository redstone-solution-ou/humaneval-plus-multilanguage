def render(case, args, expected) -> str:
    def number(v):
        if isinstance(v, float):
            return "Float(" + L.float(v) + ")"
        return "Int(" + L.int64(int(v)) + ")"

    numbers = "[" + "; ".join(number(v) for v in args[0]) + "]"
    return f"check {case} {numbers} ({L.int64(int(expected))})"
