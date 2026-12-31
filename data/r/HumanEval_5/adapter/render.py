def render(case, args, expected) -> str:
    def vec(items):
        if not items:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(x) for x in items) + ")"

    numbers, delimiter = args
    return f"check({L.int(case)}, {vec(numbers)}, {L.num(delimiter)}, {vec(expected)})"
