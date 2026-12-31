def render(case, args, expected) -> str:
    items = args[0]
    # A bool in a list of numbers is the number 0 or 1.
    all_bool = all(isinstance(x, bool) for x in items)

    def scalar(x):
        if isinstance(x, bool):
            return L.bool(x) if all_bool else L.int(int(x))
        if isinstance(x, str):
            return L.str(x)
        if isinstance(x, int):
            return L.int(x)
        return L.float(x)

    def array(xs):
        return "[" + ", ".join(scalar(x) for x in xs) + "]"

    return "check(" + ", ".join([L.int(case), array(items), array(expected)]) + ")"
