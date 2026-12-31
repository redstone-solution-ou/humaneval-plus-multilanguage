def render(case, args, expected) -> str:
    xs = ", ".join(L.double(v) for v in args[0])
    return f"check({case}, new double[] {{{xs}}}, {L.double(expected)})"
