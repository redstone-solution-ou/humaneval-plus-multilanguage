def render(case, args, expected) -> str:
    def strings_literal(values):
        return L.vector("String", [L.str(value) for value in values])

    strings, prefix = args
    return "check({}, {}, {}, {})".format(
        L.int(case),
        strings_literal(strings),
        L.str(prefix),
        strings_literal(expected),
    )
