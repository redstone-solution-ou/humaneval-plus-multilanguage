def render(case, args, expected) -> str:
    def num(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(int(value))

    coll = "[" + " ".join(num(x) for x in args[0]) + "]"
    return f"(check {case} {coll} {num(expected)})"
