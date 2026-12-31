def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.num(value)

    numbers = args[0]
    if len(numbers) == 0:
        vector = "numeric(0)"
    else:
        vector = "c(" + ", ".join(number(v) for v in numbers) + ")"
    return "check(" + L.int(case) + ", " + vector + ", " + number(expected) + ")"
