def render(case, args, expected) -> str:
    numbers = "listOf(" + ", ".join(L.long(v) for v in args[0]) + ")"
    return "check(" + L.int(case) + ", " + numbers + ", " + L.bool(expected) + ")"
