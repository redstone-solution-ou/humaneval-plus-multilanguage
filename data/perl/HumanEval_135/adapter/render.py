def render(case, args, expected) -> str:
    def num(v):
        return L.float(v) if isinstance(v, float) else L.int(v)

    arr = "[" + ", ".join(num(v) for v in args[0]) + "]"
    return f"check({case}, {arr}, {L.int(expected)})"
