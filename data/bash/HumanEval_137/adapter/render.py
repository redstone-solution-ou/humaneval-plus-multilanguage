def render(case, args, expected) -> str:
    def word(v):
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.float(v)
        if -(2 ** 63) <= v < 2 ** 63:
            return L.int(v)
        return L.str(str(v))

    if expected is None:
        kind, exp = "none", L.str("")
    elif isinstance(expected, float):
        kind, exp = "float", word(expected)
    else:
        kind, exp = "exact", word(expected)
    return " ".join(["check", str(case), kind, exp] + [word(a) for a in args])
