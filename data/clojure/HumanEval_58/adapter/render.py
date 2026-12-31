def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, float):
            return L.double(value)
        # In a list of numbers, a bool is the integer 0 or 1.
        return L.int(value)

    def vector(values):
        return "[" + " ".join(scalar(v) for v in values) + "]"

    xs, ys = args
    return f"(check {case} {vector(xs)} {vector(ys)} {vector(expected)})"
