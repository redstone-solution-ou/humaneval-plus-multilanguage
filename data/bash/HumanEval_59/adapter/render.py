def render(case, args, expected) -> str:
    return " ".join(["check", L.int(case), L.int(args[0]), L.int(expected)])
