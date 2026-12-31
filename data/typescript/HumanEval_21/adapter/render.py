def render(case, args, expected) -> str:
    def num(x):
        return L.float(x) if isinstance(x, float) else L.int(x)

    def arr(xs):
        return "[" + ", ".join(num(x) for x in xs) + "]"

    return "check(" + L.int(case) + ", " + arr(args[0]) + ", " + arr(expected) + ")"
