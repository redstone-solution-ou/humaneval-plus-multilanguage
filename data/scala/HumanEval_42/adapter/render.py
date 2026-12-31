def render(case, args, expected):
    values = args[0]
    is_float = any(isinstance(v, float) for v in list(values) + list(expected))

    def write(items):
        if is_float:
            return "List[Double](" + ", ".join(L.double(v) for v in items) + ")"
        return "List[Long](" + ", ".join(L.long(v) for v in items) + ")"

    return f"check({case}, {write(values)}, {write(expected)})"
