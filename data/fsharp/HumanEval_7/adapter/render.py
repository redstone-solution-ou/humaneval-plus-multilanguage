def render(case, args, expected) -> str:
    strings, substring = args
    return "check {} {} {} {}".format(
        L.int(case),
        L.list([L.str(s) for s in strings]),
        L.str(substring),
        L.list([L.str(s) for s in expected]),
    )
