def render(case, args, expected) -> str:
    return "check " + str(case) + " " + L.str(args[0]) + " " + L.bool(expected)
