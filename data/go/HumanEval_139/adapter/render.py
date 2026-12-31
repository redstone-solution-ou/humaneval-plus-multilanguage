def render(case, args, expected) -> str:
    # Hexadecimal has no digit limit in Python, unlike str() of a huge int.
    return "check(t, %s, %s, %s)" % (
        L.int(case),
        L.int(args[0]),
        L.str(hex(expected)),
    )
