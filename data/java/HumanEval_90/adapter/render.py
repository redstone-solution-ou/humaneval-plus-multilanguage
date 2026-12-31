def render(case, args, expected) -> str:
    numbers = "new long[] {" + ", ".join(L.long(x) for x in args[0]) + "}"
    if expected is None:
        result = "OptionalLong.empty()"
    else:
        result = "OptionalLong.of(" + L.long(expected) + ")"
    return "check(" + L.int(case) + ", " + numbers + ", " + result + ")"
