def render(case, args, expected) -> str:
    strings, prefix = args
    return "check {} {} {} {}".format(
        L.int(case),
        L.list([L.str(s) for s in strings]),
        L.str(prefix),
        L.list([L.str(s) for s in expected]),
    )
