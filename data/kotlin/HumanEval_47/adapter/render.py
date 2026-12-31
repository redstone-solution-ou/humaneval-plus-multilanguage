def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(float(x)) for x in args[0])
    return f"check({L.int(case)}, listOf<Double>({numbers}), {L.double(float(expected))})"
