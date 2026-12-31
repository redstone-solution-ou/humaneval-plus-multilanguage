def render(case, args, expected) -> str:
    def floats(values):
        return L.list([L.float(float(v)) for v in values])

    return f"check {case} {floats(args[0])} {floats(expected)}"
