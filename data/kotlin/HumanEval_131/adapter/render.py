def render(case, args, expected) -> str:
    return "check(" + ", ".join([str(case), L.bigint(args[0]), L.bigint(expected)]) + ")"
