def render(case, args, expected) -> str:
    numbers = "listOf(" + ", ".join(L.long(n) for n in args[0]) + ")"
    result = "Pair(" + L.long(expected[0]) + ", " + L.long(expected[1]) + ")"
    return "check(" + L.int(case) + ", " + numbers + ", " + result + ")"
