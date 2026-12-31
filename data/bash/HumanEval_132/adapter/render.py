def render(case, args, expected) -> str:
    want = "true" if expected else "false"
    return "check " + L.int(case) + " " + L.str(args[0]) + " " + want
