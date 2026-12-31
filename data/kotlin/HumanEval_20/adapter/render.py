def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(float(x)) for x in args[0])
    first, second = expected
    return (
        f"check({L.int(case)}, listOf<Double>({numbers}), "
        f"Pair({L.double(float(first))}, {L.double(float(second))}))"
    )
