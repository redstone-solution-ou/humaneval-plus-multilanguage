def render(case, args, expected) -> str:
    return "Check({}, {}, {})".format(case, L.bigint(args[0]), L.bool(expected))
