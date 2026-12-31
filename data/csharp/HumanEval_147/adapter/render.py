def render(case, args, expected) -> str:
    return "Test.Check(%s, %s, %s)" % (L.int(case), L.long(args[0]), L.long(expected))
