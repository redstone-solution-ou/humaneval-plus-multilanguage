def render(case, args, expected) -> str:
    numbers = args[0]
    if len(numbers) == 0:
        vector = "numeric(0)"
    else:
        vector = "c(" + ", ".join(L.num(x) for x in numbers) + ")"
    return f"check({L.int(case)}, {vector}, {L.bool(expected)})"
