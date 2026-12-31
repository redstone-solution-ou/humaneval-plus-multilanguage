def render(case, args, expected) -> str:
    numbers, threshold = args
    if numbers:
        vector = "c(" + ", ".join(L.float(x) for x in numbers) + ")"
    else:
        vector = "numeric(0)"
    return f"check({L.int(case)}, {vector}, {L.float(threshold)}, {L.bool(expected)})"
