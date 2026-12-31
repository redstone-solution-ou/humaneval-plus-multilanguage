def render(case, args, expected) -> str:
    numbers = "List.of(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + ", ".join([L.int(case), numbers, L.long(expected)]) + ")"
