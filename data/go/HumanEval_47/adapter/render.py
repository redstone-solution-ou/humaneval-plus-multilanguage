def render(case, args, expected) -> str:
    nums = "[]float64{" + ", ".join(L.float(float(x)) for x in args[0]) + "}"
    return f"check(t, {L.int(case)}, {nums}, {L.float(float(expected))})"
