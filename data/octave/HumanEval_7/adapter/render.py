def render(case, args, expected) -> str:
    strings, substring = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.cell([L.str(s) for s in strings]),
        L.str(substring),
        L.cell([L.str(s) for s in expected]),
    )
