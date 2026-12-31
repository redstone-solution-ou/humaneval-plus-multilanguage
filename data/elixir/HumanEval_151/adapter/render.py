def render(case, args, expected) -> str:
    def number(v):
        if isinstance(v, float):
            return L.float(v)
        return L.int(int(v))

    numbers = "[" + ", ".join(number(v) for v in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {L.int(int(expected))})"
