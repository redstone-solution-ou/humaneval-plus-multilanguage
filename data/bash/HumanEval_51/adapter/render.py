def render(case, args, expected) -> str:
    return " ".join(["check", L.int(case), L.str(args[0]), L.str(expected)])
