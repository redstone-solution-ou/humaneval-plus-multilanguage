def render(case, args, expected) -> str:
    items = ", ".join(L.double(v) for v in args[0])
    return f"check({case}, new double[] {{{items}}}, {L.double(expected)})"
