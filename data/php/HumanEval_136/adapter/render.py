def render(case, args, expected) -> str:
    def opt(value):
        return L.null() if value is None else L.int(value)

    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = "[" + ", ".join(opt(x) for x in expected) + "]"
    return "test_check(" + L.int(case) + ", " + numbers + ", " + result + ")"
