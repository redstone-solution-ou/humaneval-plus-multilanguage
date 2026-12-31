def render(case, args, expected) -> str:
    return "check " + " ".join([str(case), L.int(args[0]), L.int(expected)])
