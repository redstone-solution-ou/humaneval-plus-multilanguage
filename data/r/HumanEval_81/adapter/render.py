def render(case, args, expected) -> str:
    def number(x):
        return L.float(x) if isinstance(x, float) else L.num(x)

    def vector(items, encode, empty):
        if len(items) == 0:
            return empty
        return "c(" + ", ".join(encode(x) for x in items) + ")"

    grades = vector(args[0], number, "numeric(0)")
    result = vector(expected, L.str, "character(0)")
    return "check(" + L.int(case) + ", " + grades + ", " + result + ")"
