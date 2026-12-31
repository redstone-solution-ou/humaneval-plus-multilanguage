def render(case, args, expected) -> str:
    numbers = args[0]
    if numbers:
        items = "listOf(" + ", ".join(L.double(x) for x in numbers) + ")"
    else:
        items = "emptyList<Double>()"
    return f"check({case}, {items}, {L.double(expected)})"
