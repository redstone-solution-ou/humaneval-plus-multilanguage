def render(case, args, expected) -> str:
    numbers = "listOf(" + ", ".join(L.double(float(v)) for v in args[0]) + ")"
    return f"check({L.int(case)}, {numbers}, {L.double(float(expected))})"
