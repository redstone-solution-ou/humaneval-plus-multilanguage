def render(case, args, expected):
    def opt(value):
        return L.nil() if value is None else L.int(value)

    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = "(" + ", ".join(opt(x) for x in expected) + ")"
    return f"check({L.int(case)}, {numbers}, {result})"
