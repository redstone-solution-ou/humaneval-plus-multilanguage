def render(case, args, expected) -> str:
    def number(x):
        return L.float(x) if isinstance(x, float) else L.bigint(x)

    numbers = "[" + ", ".join(number(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {L.bigint(expected)})"
