def render(case, args, expected) -> str:
    numbers = "[]float64{" + ", ".join(L.float(x) for x in args[0]) + "}"
    return f"check(t, {L.int(case)}, {numbers}, {L.float(expected)})"
