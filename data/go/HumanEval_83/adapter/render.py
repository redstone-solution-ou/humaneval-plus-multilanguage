def render(case, args, expected) -> str:
    # Hexadecimal: Python limits the length of decimal conversions of big integers.
    return "check(t, %s, %s, %s)" % (
        L.int(case),
        L.int(args[0]),
        L.str(hex(expected)),
    )
