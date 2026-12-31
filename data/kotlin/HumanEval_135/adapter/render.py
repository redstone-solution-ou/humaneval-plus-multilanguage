def render(case, args, expected) -> str:
    arr = args[0]
    items = ", ".join(L.double(float(v)) for v in arr)
    return f"check({L.int(case)}, listOf<Double>({items}), {L.long(expected)})"
