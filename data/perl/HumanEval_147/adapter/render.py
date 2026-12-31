def render(case, args, expected) -> str:
    return "check(%s, %s, %s)" % (
        L.int(case),
        L.int(args[0]),
        L.int(int(expected)),
    )
