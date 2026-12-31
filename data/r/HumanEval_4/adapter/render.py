def render(case, args, expected) -> str:
    numbers = args[0]
    if numbers:
        vec = "c(" + ", ".join(L.float(x) for x in numbers) + ")"
    else:
        vec = "numeric(0)"
    return f"check({L.int(case)}, {vec}, {L.float(expected)})"
