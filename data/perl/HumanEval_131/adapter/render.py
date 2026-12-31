def render(case, args, expected) -> str:
    return "check(%s, %s, %s)" % (L.int(case), L.bigint(args[0]), L.bigint(expected))
