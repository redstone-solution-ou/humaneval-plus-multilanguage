def render(case, args, expected):
    numbers = "List.of(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + L.int(case) + ", " + numbers + ", " + L.long(expected) + ")"
