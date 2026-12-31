def render(case, args, expected) -> str:
    arr = "new long[] {" + ", ".join(L.long(x) for x in args[0]) + "}"
    if expected is None:
        exp = "OptionalLong.empty()"
    else:
        exp = "OptionalLong.of(" + L.long(expected) + ")"
    return f"check({case}, {arr}, {exp})"
