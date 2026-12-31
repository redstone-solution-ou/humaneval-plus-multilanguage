def render(case, args, expected) -> str:
    base, height = args
    return "check({}, {}, {}, {})".format(
        L.int(case), L.float(base), L.float(height), L.float(expected)
    )
