def render(case, args, expected) -> str:
    xs = "List(" + ", ".join(L.double(float(v)) for v in args[0]) + ")"
    return f"check({case}, {xs}, {L.double(float(expected))})"
