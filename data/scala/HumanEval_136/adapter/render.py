def render(case, args, expected) -> str:
    def opt(value):
        return "None" if value is None else "Some(" + L.long(value) + ")"

    numbers = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    result = "(" + opt(expected[0]) + ", " + opt(expected[1]) + ")"
    return "check(" + L.int(case) + ", " + numbers + ", " + result + ")"
